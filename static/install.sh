#!/bin/sh
# Install Regolith Desktop on Ubuntu or Debian from the Regolith package archive.
#
#   wget https://regolith-desktop.com/install.sh   # or: curl -O ...
#   less install.sh                                # read it first
#   sh install.sh --dry-run                        # show what it would do
#   sh install.sh                                  # install (asks first)
#
# Run "sh install.sh --help" for the options. The release table below also
# generates the static/install-release-*.txt helper files of the website
# (--generate-txt, --check-txt; see --help-all), so the script and the
# helpers cannot drift.

set -eu

OFFICIAL_ARCHIVE=https://archive.regolith-desktop.com
KEYRING=/usr/share/keyrings/regolith-archive-keyring.gpg
SOURCE_LIST=/etc/apt/sources.list.d/regolith.list
# The latest Regolith release: what --release defaults to.
LATEST_RELEASE=3.5

# One row per distro release:
#
#   distro version codename releases helper-release helper-sessions [apt-key]
#
# releases         Regolith releases this script installs, from
#                  <archive>/<distro>/stable <codename> vX.Y. A "/x11" suffix
#                  marks a release without the Wayland session there.
#                  "-" marks a row kept only for its helper file: installing
#                  on that distro release is refused.
# helper-*         What static/install-release-<distro>-<version>-amd64.txt
#                  documents: its Regolith release, its install hints (x11 or
#                  both sessions) and, for releases older than signed-by
#                  support, "apt-key".
#
# At release time: add the new release to the rows that get it, move
# LATEST_RELEASE and the helper releases, then run
# "sh static/install.sh --generate-txt static".
release_table() {
	cat <<'EOF'
ubuntu 20.04 focal    -                       3.1 x11 apt-key
ubuntu 22.04 jammy    3.0,3.1,3.2,3.3,3.4,3.5 3.5 both
ubuntu 22.10 kinetic  -                       2.2 x11
ubuntu 23.04 lunar    -                       3.0 x11
ubuntu 23.10 mantic   -                       3.1 x11
ubuntu 24.04 noble    3.2,3.3,3.4,3.5         3.5 both
ubuntu 24.10 oracular -                       3.3 x11
ubuntu 25.04 plucky   3.3,3.4                 3.4 x11
ubuntu 25.10 questing 3.4,3.5                 3.5 both
ubuntu 26.04 resolute 3.5                     3.5 both
debian 11    bullseye -                       3.1 x11
debian 12    bookworm 3.2,3.3,3.4,3.5/x11     3.5 x11
debian 13    trixie   3.4,3.5                 3.5 both
EOF
}

usage() {
	cat <<EOF
Usage: install.sh [OPTION]...
Add the Regolith archive for this Ubuntu or Debian release and install
Regolith Desktop.

  --release X.Y          Regolith release, stable stage only (default: the
                         latest release, $LATEST_RELEASE)
  --stage STAGE          stable, testing or unstable (default stable)
  --session SESSION      x11, wayland or both (default wayland when run
                         from a Wayland desktop, else x11)
  --look NAME            install regolith-look-NAME (default lascaille)
  -y, --yes              do not ask; run apt unattended
  --dry-run              print the commands and exit without changing anything
  --archive-url URL      archive base (default $OFFICIAL_ARCHIVE)
  -h, --help             show this help
  --help-all             also show the options for website maintainers
EOF
}

usage_all() {
	usage
	cat <<EOF

Website maintenance (keeps the site's install-release-*.txt helper files
in step with the release table; installs nothing):

  --generate-txt DIR     write the helper files to DIR
  --check-txt DIR        check that DIR's helper files match the table
EOF
}

die() {
	printf 'install.sh: %s\n' "$*" >&2
	exit 1
}

# --- Options ----------------------------------------------------------------

RELEASE=
STAGE=stable
SESSION=
LOOK=lascaille
YES=
DRY_RUN=
ARCHIVE_URL=$OFFICIAL_ARCHIVE
MODE=install
MODE_DIR=

parse_options() {
	while [ $# -gt 0 ]; do
		opt=$1
		shift
		value=
		has_value=
		case $opt in
		--*=*)
			value=${opt#*=}
			opt=${opt%%=*}
			has_value=1
			;;
		esac
		case $opt in
		--release | --stage | --session | --look | --archive-url | --generate-txt | --check-txt)
			if [ -z "$has_value" ]; then
				[ $# -gt 0 ] || die "$opt needs a value"
				value=$1
				shift
			fi
			;;
		-h | --help | --help-all | -y | --yes | --dry-run)
			[ -z "$has_value" ] || die "$opt takes no value"
			;;
		*)
			die "unknown option '$opt' (see --help)"
			;;
		esac
		case $opt in
		-h | --help)
			usage
			exit 0
			;;
		--help-all)
			usage_all
			exit 0
			;;
		-y | --yes) YES=1 ;;
		--dry-run) DRY_RUN=1 ;;
		--release)
			case $value in
			[0-9]*.[0-9]*) ;;
			*) die "--release expects X.Y, got '$value'" ;;
			esac
			case $value in
			*[!0-9.]* | *.*.*) die "--release expects X.Y, got '$value'" ;;
			esac
			RELEASE=$value
			;;
		--stage)
			case $value in
			stable | testing | unstable) STAGE=$value ;;
			*) die "--stage must be stable, testing or unstable, not '$value'" ;;
			esac
			;;
		--session)
			case $value in
			x11 | wayland | both) SESSION=$value ;;
			*) die "--session must be x11, wayland or both, not '$value'" ;;
			esac
			;;
		--look)
			case $value in
			'' | *[!a-z0-9-]*) die "--look takes lowercase letters, digits and hyphens, not '$value'" ;;
			esac
			LOOK=$value
			;;
		--archive-url)
			case $value in
			http://?* | https://?* | file:///*) ;;
			*) die "--archive-url must be an http, https or file URL, not '$value'" ;;
			esac
			ARCHIVE_URL=${value%/}
			;;
		--generate-txt | --check-txt)
			[ -n "$value" ] || die "$opt needs a directory"
			MODE=${opt#--}
			MODE_DIR=$value
			;;
		esac
	done
	if [ -n "$RELEASE" ] && [ "$STAGE" != stable ]; then
		die "--release applies to the stable stage only; the $STAGE stage has no releases"
	fi
}

# --- Host detection and the install plan ------------------------------------

# Print field $1 of os-release file $2 without its quotes.
os_field() {
	sed -n "s/^$1=//p" "$2" | sed -e 's/^"\(.*\)"$/\1/' -e "s/^'\(.*\)'\$/\1/" | tail -n 1
}

# Print x11 or wayland for the graphical session this script runs in, or
# nothing when it cannot tell (a text console, ssh, a container).
current_session_type() {
	case ${XDG_SESSION_TYPE:-} in
	x11 | wayland)
		echo "$XDG_SESSION_TYPE"
		return
		;;
	esac
	# Xwayland sets DISPLAY in Wayland sessions too, so check Wayland first.
	if [ -n "${WAYLAND_DISPLAY:-}" ]; then
		echo wayland
	elif [ -n "${DISPLAY:-}" ]; then
		echo x11
	fi
}

# Print "codename releases" for distro $1 version $2, or nothing.
find_row() {
	release_table | while read -r distro version codename releases _; do
		if [ "$distro" = "$1" ] && [ "$version" = "$2" ]; then
			printf '%s %s\n' "$codename" "$releases"
		fi
	done
}

# Work out everything the install needs, refusing anything unsupported.
# Nothing is written before this returns.
plan_install() {
	os_release=/etc/os-release
	[ -r "$os_release" ] || os_release=/usr/lib/os-release
	[ -r "$os_release" ] || die "cannot read /etc/os-release"
	DISTRO=$(os_field ID "$os_release")
	VERSION=$(os_field VERSION_ID "$os_release")
	CODENAME=$(os_field VERSION_CODENAME "$os_release")

	# Derivatives (ID_LIKE=ubuntu and the like) are refused on purpose: their
	# codenames and package sets do not match Regolith's builds.
	case $DISTRO in
	ubuntu | debian) ;;
	*) die "'${DISTRO:-unknown}' is not supported: this script installs on Ubuntu and Debian only" ;;
	esac
	[ -n "$VERSION" ] || die "$DISTRO without VERSION_ID (testing or sid) is not supported; see the install page"
	row=$(find_row "$DISTRO" "$VERSION")
	[ -n "$row" ] || die "$DISTRO $VERSION is not supported by Regolith"
	read -r row_codename releases <<EOF
$row
EOF
	[ "$CODENAME" = "$row_codename" ] ||
		die "$DISTRO $VERSION should be '$row_codename', but VERSION_CODENAME is '$CODENAME'"
	[ "$releases" != - ] || die "$DISTRO $VERSION ($CODENAME) is no longer supported by Regolith"

	command -v dpkg >/dev/null 2>&1 || die "dpkg not found"
	ARCH=$(dpkg --print-architecture)
	case $ARCH in
	amd64 | arm64) ;;
	*) die "architecture '$ARCH' is not supported: Regolith is built for amd64 and arm64" ;;
	esac

	sway=1
	if [ "$STAGE" = stable ]; then
		chosen=${RELEASE:+1}
		RELEASE=${RELEASE:-$LATEST_RELEASE}
		case ",$releases," in
		*",$RELEASE,"*) ;;
		*",$RELEASE/x11,"*) sway= ;;
		*)
			available=$(printf '%s' "$releases" | sed -e 's,/x11,,g' -e 's/,/, /g')
			[ -n "$chosen" ] ||
				die "the latest release, Regolith $RELEASE, is not available for $DISTRO $VERSION ($CODENAME); choose an older one with --release: $available"
			die "Regolith $RELEASE is not available for $DISTRO $VERSION ($CODENAME); choose --release from: $available"
			;;
		esac
		suite=stable
		component=v$RELEASE
	else
		# The testing and unstable stages carry both sessions everywhere.
		suite=$STAGE
		component=main
	fi
	# One session by default: the one matching the desktop this runs in,
	# else X11, which also works with the proprietary NVIDIA driver.
	SESSION_REASON=
	if [ -z "$SESSION" ]; then
		SESSION=x11
		case $(current_session_type) in
		wayland)
			if [ -n "$sway" ]; then
				SESSION=wayland
				SESSION_REASON="this desktop runs Wayland"
			else
				SESSION_REASON="this desktop runs Wayland, but the Wayland session is not published for Regolith $RELEASE on $CODENAME"
			fi
			;;
		x11) SESSION_REASON="this desktop runs X11" ;;
		*) SESSION_REASON="no graphical session was detected" ;;
		esac
	elif [ -z "$sway" ] && [ "$SESSION" != x11 ]; then
		die "the Wayland session is not published for Regolith $RELEASE on $CODENAME; use --session x11"
	fi

	PACKAGES=regolith-desktop
	case $SESSION in x11 | both) PACKAGES="$PACKAGES regolith-session-flashback" ;; esac
	case $SESSION in wayland | both) PACKAGES="$PACKAGES regolith-session-sway" ;; esac
	PACKAGES="$PACKAGES regolith-look-$LOOK"
	SOURCE_LINE="deb [arch=$ARCH signed-by=$KEYRING] $ARCHIVE_URL/$DISTRO/$suite $CODENAME $component"
}

# Print a one-line summary of the plan.
describe() {
	case $SESSION in
	x11) sessions="the X11 session" ;;
	wayland) sessions="the Wayland session" ;;
	both) sessions="the X11 and Wayland sessions" ;;
	esac
	if [ "$STAGE" != stable ]; then
		what="Regolith ($STAGE stage)"
	elif [ "$RELEASE" = "$LATEST_RELEASE" ]; then
		what="Regolith $RELEASE (the latest release)"
	else
		what="Regolith $RELEASE (the latest release is $LATEST_RELEASE)"
	fi
	echo "$what with $sessions for $DISTRO $VERSION ($CODENAME, $ARCH)"
}

# Explain a session chosen by default, and how to choose another.
describe_session_choice() {
	[ -n "$SESSION_REASON" ] || return 0
	case $SESSION in
	x11) other=wayland ;;
	*) other=x11 ;;
	esac
	echo "Session: $SESSION, because $SESSION_REASON."
	[ -n "$sway" ] || return 0
	echo "Use --session $other for the other session, or --session both for both."
}

# Print shell commands equivalent to what install_regolith does. They are
# written for people to read and copy, so they use curl and gpg; the script
# itself needs neither.
print_plan() {
	sudo=
	[ "$(id -u)" -eq 0 ] || sudo='sudo '
	frontend=
	[ -z "$YES" ] || frontend='env DEBIAN_FRONTEND=noninteractive '
	echo "curl -fsSL $ARCHIVE_URL/regolith.key | gpg --dearmor | ${sudo}tee $KEYRING >/dev/null"
	echo "echo '$SOURCE_LINE' | ${sudo}tee $SOURCE_LIST >/dev/null"
	echo "${sudo}apt-get update"
	echo "${sudo}${frontend}apt-get install -y $PACKAGES"
}

# --- Installing -------------------------------------------------------------

as_root() {
	if [ "$(id -u)" -eq 0 ]; then
		"$@"
	else
		sudo "$@"
	fi
}

check_privileges() {
	[ "$(id -u)" -eq 0 ] && return 0
	command -v sudo >/dev/null 2>&1 || die "run this script as root, or install sudo"
	sudo true || die "sudo failed; nothing was changed"
}

# Ask on the terminal, never on stdin: stdin is the script itself when it
# is piped into sh.
confirm() {
	(: </dev/tty) 2>/dev/null ||
		die "no terminal to ask for confirmation; re-run with --yes to install unattended"
	{
		echo "About to install $(describe):"
		describe_session_choice
		print_plan | sed 's/^/  /'
		printf 'Continue? [y/N] '
	} >/dev/tty
	read -r answer </dev/tty || answer=
	case $answer in
	[yY] | [yY][eE][sS]) ;;
	*) die "cancelled; nothing was changed" ;;
	esac
}

# Download URL $1 to file $2 with curl or wget when present, else with apt's
# own downloader, which minimal systems always have (and which reads file:).
fetch() {
	if command -v curl >/dev/null 2>&1; then
		curl -fsSL -o "$2" "$1"
	elif command -v wget >/dev/null 2>&1 && [ "${1#file:}" = "$1" ]; then
		wget -q -O "$2" "$1"
	else
		/usr/lib/apt/apt-helper download-file "$1" "$2"
	fi
}

# Turn the ASCII-armored key on stdin into the binary keyring apt expects.
dearmor() {
	if command -v gpg >/dev/null 2>&1; then
		gpg --batch --no-options --homedir "$WORK/gnupg" --dearmor
	else
		# The armor is header lines up to the first blank line, base64 data,
		# a "=XXXX" checksum line and an END line. Keep only the data.
		tr -d '\r' | sed -e '1,/^[[:space:]]*$/d' -e '/^=/d' -e '/^-----END /d' | base64 -d
	fi
}

# Install file $1 at $2 with mode 0644, atomically, unless already identical.
put_file() {
	cmp -s "$1" "$2" && return 0
	as_root install -D -m 0644 "$1" "$2.new"
	as_root mv -f "$2.new" "$2"
}

install_regolith() {
	WORK=$(mktemp -d)
	trap 'rm -rf "$WORK"' EXIT
	trap 'exit 1' HUP INT TERM
	# Run as root, apt's downloader switches to the _apt user, which must be
	# able to reach and write the download directory.
	chmod 0755 "$WORK"
	mkdir "$WORK/download"
	mkdir -m 0700 "$WORK/gnupg"
	if [ "$(id -u)" -eq 0 ] && id _apt >/dev/null 2>&1; then
		chown _apt "$WORK/download"
	fi

	key=$WORK/download/regolith.key
	fetch "$ARCHIVE_URL/regolith.key" "$key" </dev/null ||
		die "could not download $ARCHIVE_URL/regolith.key"
	grep -q '^-----BEGIN PGP PUBLIC KEY BLOCK-----' "$key" ||
		die "$ARCHIVE_URL/regolith.key is not an armored OpenPGP key"
	dearmor <"$key" >"$WORK/keyring.gpg"
	[ -s "$WORK/keyring.gpg" ] || die "could not dearmor $ARCHIVE_URL/regolith.key"
	put_file "$WORK/keyring.gpg" "$KEYRING"

	printf '%s\n' "$SOURCE_LINE" >"$WORK/regolith.list"
	put_file "$WORK/regolith.list" "$SOURCE_LIST"

	# Package names are checked above, so word splitting $PACKAGES is safe.
	# shellcheck disable=SC2086
	if [ -n "$YES" ]; then
		as_root env DEBIAN_FRONTEND=noninteractive apt-get update </dev/null
		as_root env DEBIAN_FRONTEND=noninteractive apt-get install -y $PACKAGES </dev/null
	else
		# Already confirmed; the terminal stays available for debconf questions
		# such as the choice of display manager.
		as_root apt-get update </dev/null
		as_root apt-get install -y $PACKAGES </dev/tty
	fi
	echo "Installed $(describe)."
	echo "Restart the login manager (or reboot) and pick a Regolith session."
}

# --- Helper files -----------------------------------------------------------

# Print the helper file for one table row. Its commands are literal text
# because people copy them by hand.
helper_txt() { # distro version codename releases helper-release sessions [apt-key]
	url=$OFFICIAL_ARCHIVE
	echo "# Register the Regolith public key to your local apt"
	if [ "${7:-}" = apt-key ]; then
		echo "wget -qO - $url/regolith.key | sudo apt-key add -"
		options="arch=amd64"
	else
		echo "wget -qO - $url/regolith.key | gpg --dearmor | sudo tee $KEYRING > /dev/null"
		options="arch=amd64 signed-by=$KEYRING"
	fi
	echo
	echo "# Add the repository URL to your local apt"
	echo "echo deb \"[$options] $url/$1/stable $3 v$5\" | \\"
	echo "sudo tee $SOURCE_LIST"
	echo
	echo "# Update apt"
	echo "sudo apt update"
	install="sudo apt install regolith-desktop"
	look=regolith-look-lascaille
	if [ "$6" = both ]; then
		echo "echo \"Regolith Desktop can be installed with the Wayland session (sway) by executing: $install regolith-session-sway $look\""
		echo "echo \"or with the X11 session (i3) by executing: $install regolith-session-flashback $look\""
	else
		echo "echo Regolith Desktop can be installed by executing: $install regolith-session-flashback $look"
	fi
	case ",$4," in
	*",$5/x11,"*)
		case $1 in debian) name=Debian ;; *) name=Ubuntu ;; esac
		echo "echo $name $2 has the X11 session only: regolith-session-sway is not available."
		;;
	esac
}

generate_txt() {
	mkdir -p "$1"
	release_table | while read -r distro version codename releases helper sessions key; do
		helper_txt "$distro" "$version" "$codename" "$releases" "$helper" "$sessions" "$key" \
			>"$1/install-release-$distro-$version-amd64.txt"
	done
}

check_txt() {
	[ -d "$1" ] || die "no such directory: $1"
	WORK=$(mktemp -d)
	trap 'rm -rf "$WORK"' EXIT
	generate_txt "$WORK"
	status=0
	for file in "$WORK"/install-release-*.txt; do
		name=${file##*/}
		if [ ! -e "$1/$name" ]; then
			echo "missing: $1/$name" >&2
			status=1
		elif ! cmp -s "$file" "$1/$name"; then
			echo "differs: $1/$name" >&2
			status=1
		fi
	done
	for file in "$1"/install-release-*.txt; do
		[ -e "$file" ] || continue
		if [ ! -e "$WORK/${file##*/}" ]; then
			echo "unexpected: $file" >&2
			status=1
		fi
	done
	if [ "$status" -ne 0 ]; then
		echo "The helper files do not match the release table; run: sh static/install.sh --generate-txt $1" >&2
		exit 1
	fi
	echo "The helper files in $1 match the release table."
}

# --- Main -------------------------------------------------------------------

main() {
	parse_options "$@"
	case $MODE in
	generate-txt)
		generate_txt "$MODE_DIR"
		return
		;;
	check-txt)
		check_txt "$MODE_DIR"
		return
		;;
	esac
	plan_install
	if [ -n "$DRY_RUN" ]; then
		echo "# Dry run, nothing is changed. $(describe):"
		describe_session_choice | sed 's/^/# /'
		print_plan
		return
	fi
	check_privileges
	if [ -n "$YES" ]; then
		echo "Installing $(describe)."
		describe_session_choice
	else
		confirm
	fi
	install_regolith
}

# Everything above only defines functions, so a truncated download of this
# script cannot run half of it.
main "$@"
