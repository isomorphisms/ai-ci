# Proposed acceptance ledger addition

Reuse `idric-orthogonal/run.sh`'s separation of source identity, compiler check, negative fixture, compiled execution and independent oracle, and android-NDK's separate checked DEX and ART gates. Do not add a new universal CI system or approve a physical improvement from a host receipt.

Record per artifact, exact repo refs + compiler binary/version + backend identity + input hash + output hash:

```
stage  host-declaration-oracle          PASS|FAIL|NOT_RUN
stage  compiler-typecheck               PASS|FAIL|NOT_RUN
stage  contradictory-typecheck          REFUSED|FAIL|NOT_RUN
stage  compiled-host-execution          PASS|FAIL|NOT_RUN
stage  native-representation            PASS|FAIL|NOT_RUN
stage  native-execution                 PASS|FAIL|NOT_RUN
stage  offline-dex-oracle               PASS|FAIL|NOT_RUN
stage  direct-dex-emission              PASS|FAIL|NOT_RUN
stage  independent-dex-decode           PASS|FAIL|NOT_RUN
stage  art-loaded-and-executed          PASS|FAIL|NOT_RUN
stage  installed-app-readiness          PASS|FAIL|NOT_RUN
stage  physical-c67-display-and-input   PASS|FAIL|NOT_RUN
```

Add fixture-relative paths to actual receipts after review; do not mark a stage PASS for a different artifact, target, pinned revision or oracle. `REFUSED` must identify the expected rejection (not arbitrary build failure). Offline fixture bytes are not direct backend output. The first integration is a documentation/receipt extension only; workflow wiring waits until the named fixture compiles and has a maintained acceptance command. Physical timing remains an external device result with baseline and raw repeated trials.
