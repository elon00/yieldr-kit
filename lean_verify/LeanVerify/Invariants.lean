import LeanVerify.Transitions
namespace LeanVerify
def yieldr_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldr_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
