# shellcheck shell=bash
# fluidity-window minimize / restore: the yellow traffic light and the dock's minimized windows.
source "$(dirname "$0")/lib.sh"
source "$(dirname "$0")/stubs.sh"
sandbox
cat >"$SANDBOX/stubs/hyprctl" <<STUB
#!/usr/bin/env bash
echo "hyprctl \$*" >> "$LOG"
case "\$1" in
  activewindow) echo '{"address":"0xabc","workspace":{"name":"2"}}' ;;
  activeworkspace) echo '{"id":3,"name":"3"}' ;;
esac
STUB
chmod +x "$SANDBOX/stubs/hyprctl"
t() { if called "$1"; then ok "$name"; else fail "$name" "$(calls | paste -sd';')"; fi; }

fluidity-window minimize
name="minimize moves the focused window to the minimized workspace, without following it"
t 'hl.dsp.window.move({ workspace = "special:minimized", window = "address:0xabc", follow = false })'

: >"$LOG"; fluidity-window restore 0xdef
name="restore brings the window to the current workspace"
t 'hl.dsp.window.move({ workspace = "3", window = "address:0xdef", follow = true })'
name="restore focuses it"
t 'hl.dsp.focus({ window = "address:0xdef" })'

status "restore needs an address" 1 fluidity-window restore
done_testing
