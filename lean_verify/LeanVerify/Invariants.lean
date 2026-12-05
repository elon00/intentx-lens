import LeanVerify.Transitions
namespace LeanVerify
def intentx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intentx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
