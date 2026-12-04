import LeanVerify.Transitions
namespace LeanVerify
def rigxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rigxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
