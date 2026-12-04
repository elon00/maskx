import LeanVerify.Transitions
namespace LeanVerify
def maskxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= maskxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
