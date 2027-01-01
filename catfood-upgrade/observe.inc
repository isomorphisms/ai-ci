# Host instrumentation for the Android stage-zero runner. Its /bin/sh
# functions and their temporary environment are part of the interface.
# Keep the temporary tree for ai-ci. The parent owns its eventual cleanup.
umask 022
printf '%s\n' "$work" > "$AICI_PROBE/work"
printf '%s\t%s\n' "$TARGET" "$EXPECTED_ABI" > "$AICI_PROBE/profile"

run_case() {
    printf '%s\t%s\n' "$1" "$2" >> "$AICI_PROBE/dispatch"
    # Only this operation is in scope. Never add a call the runner omitted.
    if [ "$1" = "$AICI_OPERATION" ] && [ "$2" = "$AICI_HANDLER" ]; then
        aici_original_run_case "$@"
    fi
}

# Snapshot both actual prefixes immediately before handing them to the
# packaged installer. A second install cannot overwrite the first witness.
sh() {
    if [ "$1" != "$payload/catfood/android/install.sh" ]; then
        command sh "$@"
        return $?
    fi
    case "$CATFOOD_ROOT" in
        "$work/catfood-fixture/positive") phase=positive ;;
        "$work/catfood-fixture/protected") phase=protected ;;
        *) return 90 ;;
    esac
    mkdir "$AICI_PROBE/$phase" || return 91
    cp -p "$AICI_PROBE/unrelated" "$CATFOOD_ROOT/bin/user-tool" || return 92
    if [ "$phase" = protected ]; then
        # Names alone do not establish that Cat Food owns a launcher.
        cp -p "$AICI_PROBE/unrelated" "$CATFOOD_ROOT/bin/az" || return 92
        ln -s "$AICI_PROBE/unrelated" "$CATFOOD_ROOT/bin/ick" || return 92
    fi
    cp -a "$CATFOOD_ROOT/bin" "$AICI_PROBE/$phase/before" || return 93
    command sh "$@"
    installer_exit=$?
    printf '%s\n' "$installer_exit" > "$AICI_PROBE/$phase/status"
    return "$installer_exit"
}
