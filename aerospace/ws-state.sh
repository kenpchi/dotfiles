#!/usr/bin/env bash
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

STATE_FILE="${XDG_CACHE_HOME:-$HOME/.cache}/aerospace-app-ws.tsv"
LOCK_DIR="${STATE_FILE}.lock"

mkdir -p "$(dirname "$STATE_FILE")"
touch "$STATE_FILE"

app_key() {
	local bundle_id="$1"
	local app_name="$2"

	if [[ -n "$bundle_id" && "$bundle_id" != "NULL-APP-BUNDLE-ID" ]]; then
		printf '%s' "$bundle_id"
	else
		printf 'name:%s' "$app_name"
	fi
}

valid_workspace() {
	[[ "$1" =~ ^[1-9A-F]$ ]]
}

save_mapping() (
	local key="$1"
	local workspace="$2"
	local tmp=""
	local attempt

	[[ -n "$key" ]] || return 1
	valid_workspace "$workspace" || return 1

	for ((attempt = 0; attempt < 20; attempt++)); do
		if mkdir "$LOCK_DIR" 2>/dev/null; then
			break
		fi
		sleep 0.05
	done

	[[ -d "$LOCK_DIR" ]] || return 1

	trap '[[ -z "$tmp" ]] || rm -f "$tmp"; rmdir "$LOCK_DIR" 2>/dev/null || true' EXIT

	tmp="$(mktemp "${STATE_FILE}.XXXXXX")"

	awk -F '\t' -v key="$key" '$1 != key' "$STATE_FILE" >"$tmp"
	printf '%s\t%s\n' "$key" "$workspace" >>"$tmp"

	mv "$tmp" "$STATE_FILE"
)

move_window() {
	local workspace="$1"
	local window_id=""
	local bundle_id=""
	local app_name=""
	local key=""

	valid_workspace "$workspace" || exit 1

	IFS='|' read -r window_id bundle_id app_name < <(
		aerospace list-windows --focused \
			--format '%{window-id}|%{app-bundle-id}|%{app-name}'
	)

	[[ -n "$window_id" ]] || exit 0

	key="$(app_key "$bundle_id" "$app_name")"

	aerospace move-node-to-workspace --window-id "$window_id" "$workspace"

	save_mapping "$key" "$workspace"

	aerospace workspace "$workspace"
}

restore_window() {
	local window_id="${AEROSPACE_WINDOW_ID:-}"
	local bundle_id=""
	local app_name=""
	local key=""
	local workspace=""

	[[ "$window_id" =~ ^[0-9]+$ ]] || exit 0

	{
		IFS= read -r bundle_id || true
		IFS= read -r app_name || true
	} < <(
		aerospace echo --window-id "$window_id" \
			-- '%{app-bundle-id}' '%{app-name}'
	)

	key="$(app_key "$bundle_id" "$app_name")"
	[[ -n "$key" ]] || exit 0

	workspace="$(
		awk -F '\t' -v key="$key" \
			'$1 == key { print $2; exit }' "$STATE_FILE"
	)"

	[[ -n "$workspace" ]] || exit 0
	valid_workspace "$workspace" || exit 0

	aerospace move-node-to-workspace \
		--window-id "$window_id" \
		"$workspace"
}

case "${1:-}" in
move)
	move_window "${2:-}"
	;;
restore)
	restore_window
	;;
*)
	printf 'Usage: %s {move <workspace>|restore}\n' "$0" >&2
	exit 1
	;;
esac
