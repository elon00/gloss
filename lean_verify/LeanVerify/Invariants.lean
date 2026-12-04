import LeanVerify.Transitions
namespace LeanVerify
def glossSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= glossMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
