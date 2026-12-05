import LeanVerify.Transitions
namespace LeanVerify
def arbiter_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arbiter_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
