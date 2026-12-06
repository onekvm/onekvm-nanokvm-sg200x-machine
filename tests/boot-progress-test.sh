#!/bin/sh
# Firstboot checkpoints when the Pro boot splash is available.
set -eu
project=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"
cat >"$work/bin/onekvm-boot-splash" <<SH
#!/bin/sh
printf '%s\n' "\$*" >>"$work/calls"
SH
chmod +x "$work/bin/onekvm-boot-splash"
export PATH=$work/bin:$PATH
. "$project/firstboot/15-nanokvm-firstboot"
nanokvm_oled_state() { :; }

nanokvm_splash boot
splash_language=zh
nanokvm_splash install 3
nanokvm_splash_progress storage
nanokvm_splash boot
nanokvm_splash error
cat >"$work/expected" <<'OUT'
--language en --progress 5 boot
--language zh install 3
progress storage
--language zh --progress storage boot
--language zh error
OUT
cmp "$work/expected" "$work/calls"

echo 'firstboot boot bar tests passed'
