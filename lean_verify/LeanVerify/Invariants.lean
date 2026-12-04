import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_crosschain_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_crosschain_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
