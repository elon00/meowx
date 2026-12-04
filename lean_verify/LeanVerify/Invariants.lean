import LeanVerify.Transitions
namespace LeanVerify
def meowxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meowxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
