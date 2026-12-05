-- Grounded in nanopay-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nanopay_gateUnitCostWei : Nat := 100000
def nanopay_gateMaxCap : Nat := 10000
def nanopay_gateDecimals : Nat := 18
inductive NanopayGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
