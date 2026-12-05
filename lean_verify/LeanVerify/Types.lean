-- Grounded in craftx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def craftx_gateUnitCostWei : Nat := 100000
def craftx_gateMaxCap : Nat := 10000
def craftx_gateDecimals : Nat := 18
inductive CraftxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
