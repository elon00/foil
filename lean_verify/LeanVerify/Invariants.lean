import LeanVerify.Transitions
namespace LeanVerify
def foilSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= foilMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
