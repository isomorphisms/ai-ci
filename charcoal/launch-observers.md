# Charcoal launch samples

The [native launch workflow](../.github/workflows/charcoal-pasteboard.yml)
checks Pasteboard and Chord Changes. The [instrument workflow](../.github/workflows/charcoal-instruments.yml)
checks six sensor apps. The workflows retain the producer runs, APK hashes
and internal certificate from the [original observers](https://github.com/isomorphisms/ai-ci/commit/4ff55688f8cafb6cd523da0a2e7dd3012f003b4c).
Unavailable APKs block their own rows. These fixtures are for CI only.

The native workflow also exercises the observer without downloading an APK.
It checks foreground identity, day/night parsing and the dark-frame guard
against positive and negative controls. On fresh x86_64 emulators running
API 29 and 34 it requests day, night and day again. Each transition requires
one matching service reply and one active configuration with exactly one
matching qualifier. The test crosses real replies and configurations to
confirm disagreement fails. Only the verified API 29 emulator uses adb root.

Each app row checks installation into a fresh namespace, replacement with
the same APK, the resumed component and sampled pixels. On the single
display, every resumed record must identify the expected component for
user 0. The launch samplers require a single decoded 480×960 PNG before
sampling fixed coordinates. Other frame checks can use different sizes.
After capture, the observer rereads the mode without changing it and
rechecks the component. The receipt requires a return to day mode and
a separate readback of both the service and resources. The source snapshots and
runtime identities accompany the observations. These tests cover settled
launch frames. Startup transitions, rotation, sensor accuracy and physical
devices remain outside their scope.
