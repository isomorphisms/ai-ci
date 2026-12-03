# Storage fixture acceptance

`verify-fixture.grease RECEIPT_DIR EXPECTED_IB_REV EXPECTED_RUNTIME_SHA256
[EXPECTED_IB_TREE]` validates the existing IB retained-source fixture receipt.
Kitchen executes the committed test source through a declared Grease runtime
and Flexible Pipes schedules its replay. The verifier checks an independently
supplied IB revision and runtime digest, rehashes both streams, requires
semantic completion, and rejects live and physical claims. Supply the fourth
argument from the expected IB checkout's commit tree (for example
`git rev-parse "$EXPECTED_IB_REV^{tree}"`) to bind the recorded tree as well.
The existing three-argument call checks the IB tree field's format.

`tests/storage-fixture.grease` exercises both receipt types, including valid
original and identity-bound calls and targeted scope, identity, stream and
omitted-evidence controls. Live OpenAI, SDF and C67 qualification requires
independent receipts.
