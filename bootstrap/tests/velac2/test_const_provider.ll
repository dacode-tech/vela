; test_const_provider.ll — Provides external constants for cross-module testing.
; Used by t405_cross_module_const.vl to verify P-LIVE-020 fix.

@TEST_MAGIC = constant i64 42
@TEST_ZERO = constant i64 0
@TEST_LARGE = constant i64 1099511628211
@TEST_BITS = constant i64 255
@TEST_NEG = constant i64 -7
