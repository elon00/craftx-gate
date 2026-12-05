import LeanVerify.Invariants
namespace LeanVerify
theorem craftx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : craftx_gateMint st amt val = none := by
  simp [craftx_gateMint, hLock]

theorem craftx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * craftx_gateUnitCostWei) : craftx_gateMint st amt val = none := by
  unfold craftx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem craftx_gate_zero_owner_rejected (st : ContractState) :
    craftx_gateAcceptOwner st 0 = none := by
  simp [craftx_gateAcceptOwner]
end LeanVerify
