import LeanVerify.Transitions
namespace LeanVerify
def panoramix_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= panoramix_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
