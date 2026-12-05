import LeanVerify.Correctness
namespace LeanVerify
def craftx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (craftx_gateMint craftx_gateInit 2 (2 * craftx_gateUnitCostWei)).isSome = true := by decide
example : craftx_gateMint { craftx_gateInit with locked := 2 } 1 craftx_gateUnitCostWei = none := by decide
example : craftx_gateAcceptOwner craftx_gateInit 0 = none := by decide
end LeanVerify
