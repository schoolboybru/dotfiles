#!/bin/bash
# Lists Spaceman's active and occupied workspaces for the StableBar workspaces widget.

spaceman=/opt/homebrew/bin/spaceman

if ! state=$("$spaceman" ctl debug 2>/dev/null); then
  echo '{"text":"","hidden":true}'
  exit 0
fi

printf '%s' "$state" | jq -c --arg spaceman "$spaceman" '
  (.active_workspaces | map(tostring)) as $active
  | ([.tiles[].workspace, .floating[].workspace?, .active_workspaces[]]
      | map(tostring) | unique
      | sort_by(if test("^[0-9]+$") then [0, (tonumber | if . == 0 then 10 else . end)] else [1, .] end)) as $spaces
  | {
      text: "",
      lists: {
        workspaces: [$spaces[] | {
          name: .,
          command: "\($spaceman) ctl switch \(.)",
          style: (if . as $s | $active | index($s) then "active" else "idle" end)
        }]
      },
      styles: {
        active: { background: "#2cf9ed", foreground: "#003547" },
        idle: { background: "#003547", foreground: "#ffffff" }
      }
    }'
