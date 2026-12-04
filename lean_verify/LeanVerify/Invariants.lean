import LeanVerify.Transitions
namespace LeanVerify
def poemSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poemMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
