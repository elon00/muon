import LeanVerify.Transitions
namespace LeanVerify
def muonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= muonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
