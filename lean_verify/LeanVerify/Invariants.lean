import LeanVerify.Transitions
namespace LeanVerify
def prunella_accentor_tunerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prunella_accentor_tunerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
