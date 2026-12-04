import LeanVerify.Transitions
namespace LeanVerify
def enclavexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enclavexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
