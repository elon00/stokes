import LeanVerify.Transitions
namespace LeanVerify
def stokesSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stokesMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
