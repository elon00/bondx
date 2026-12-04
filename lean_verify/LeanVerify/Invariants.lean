import LeanVerify.Transitions
namespace LeanVerify
def bondxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bondxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
