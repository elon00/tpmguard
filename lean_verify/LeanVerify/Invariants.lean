import LeanVerify.Transitions
namespace LeanVerify
def tpmguardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tpmguardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
