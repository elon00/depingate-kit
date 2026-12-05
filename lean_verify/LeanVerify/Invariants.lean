import LeanVerify.Transitions
namespace LeanVerify
def depingate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= depingate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
