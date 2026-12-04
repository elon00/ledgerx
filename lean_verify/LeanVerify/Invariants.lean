import LeanVerify.Transitions
namespace LeanVerify
def ledgerxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ledgerxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
