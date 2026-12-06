import LeanVerify.Transitions
namespace LeanVerify
def veribuild_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veribuild_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
