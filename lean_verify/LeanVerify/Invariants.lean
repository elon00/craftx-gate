import LeanVerify.Transitions
namespace LeanVerify
def craftx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= craftx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
