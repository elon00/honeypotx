import LeanVerify.Transitions
namespace LeanVerify
def honeypotxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= honeypotxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
