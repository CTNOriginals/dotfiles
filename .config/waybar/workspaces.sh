#!/usr/bin/env bash
# Shows the current hypr context and its workspace slots.
# State comes from ~/.config/hypr/workspace/context.lua.
# Only shows workspaces on this bar's monitor (WAYBAR_OUTPUT_NAME, set by waybar).

STATE="$XDG_RUNTIME_DIR/hypr-ctx"
NAMES="$XDG_RUNTIME_DIR/hypr-ctx-names"
SOCK="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

render() {
	local ctx locked
	ctx=$(sed -n 1p "$STATE" 2>/dev/null)
	locked=$(sed -n 2p "$STATE" 2>/dev/null)
	name=$(sed -n "s/^${ctx:-1} //p" "$NAMES" 2>/dev/null)

	jq -rn \
		--argjson ctx "${ctx:-1}" \
		--arg locked "$locked" \
		--arg out "$WAYBAR_OUTPUT_NAME" \
		--arg name "$name" \
		--argjson ws "$(hyprctl workspaces -j)" \
		--argjson mons "$(hyprctl monitors -j)" '
		def icons: {"1": "", "2": "", "3": "", "4": "", "5": "", "6": ""};
		($locked | split(",") | map(select(. != "") | tonumber)) as $lock
		| ($mons | map(.activeWorkspace.id)) as $visible
		| [ $ws[]
			| select(.id > 0 and ($out == "" or .monitor == $out))
			| ((.id - 1) % 10 + 1) as $slot
			| select(if ($lock | index($slot)) then .id == $slot else ((.id - 1) / 10 | floor) + 1 == $ctx end)
			| { slot: $slot, active: (.id as $id | $visible | index($id) != null), locked: ($lock | index($slot) != null) } ]
		| sort_by(.slot)
		| map(
			(icons[.slot | tostring] // (if .active then "" else "" end)) as $icon
			# Locked slots are green instead of blue/gray
			| (if .locked then "#34c759" else "#007aff" end) as $fill
			| if .active
				then "<span background=\"\($fill)\" color=\"#ffffff\">  \(.slot) \($icon)  </span>"
				else "<span color=\"\(if .locked then "#34c759" else "#858585" end)\">  \(.slot) \($icon)  </span>"
			end)
		| "<span color=\"#007aff\"><b> \($ctx)\(if $name != "" then " \($name | @html)" else "" end) </b></span><span color=\"#2a2a2a\">|</span>" + join(" ")
	'
}

render
socat -U - "UNIX-CONNECT:$SOCK" | while read -r line; do
	case "$line" in
	workspace\>\>* | createworkspace\>\>* | destroyworkspace\>\>* | moveworkspace\>\>* | focusedmon\>\>* | custom\>\>ctx*)
		render
		;;
	esac
done
