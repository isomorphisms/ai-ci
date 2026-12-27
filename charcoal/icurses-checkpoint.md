# iCurses charcoal checkpoint

The [checkpoint workflow](../.github/workflows/charcoal-icurses.yml) checks out
[dilapidated-shed/icurses PR #6, “Preserve the configured terminal colors in iCurses and its iLua demo”](https://github.com/dilapidated-shed/icurses/pull/6)
at [`6253a63499a4c3a95735b1ac0169850f387b4dbc`](https://github.com/dilapidated-shed/icurses/commit/6253a63499a4c3a95735b1ac0169850f387b4dbc).
The application inherits the terminal's configured foreground and background
through ANSI 39/49. The terminal controls the resulting colors.

[Run 42010934828](https://github.com/isomorphisms/ai-ci/actions/runs/42010934828)
passed the host C and iLua tests and the Android 14 x86_64 terminal tests.
The ARM64 job built a runtime package. It did not execute it on the C67.
The workflow pins the Icky compiler action, modified Lua, stock Lua control
and independent observer separately.

The [retained patch](patches/icurses-terminal-defaults.patch) records the
earlier recovery work. [Run 41961330436](https://github.com/isomorphisms/ai-ci/actions/runs/41961330436)
tested the earlier `dac8aa64292a54248b1c6804b9e9e60e5d296ce0` revision before
the product branch was published. Keep its artifacts separate from the
published revision's results.

API 29 and physical C67 execution remain untested by this checkpoint.
Shared executable admission still depends on the product owner's prerequisite.
