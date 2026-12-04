import LeanVerify.Transitions
namespace LeanVerify
def quantum_certificatesSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_certificatesMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
