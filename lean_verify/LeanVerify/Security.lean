import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_crosschain_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_crosschain_dashboardMint st amt val = none := by
  simp [qmoosa_crosschain_dashboardMint, hLock]

theorem qmoosa_crosschain_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_crosschain_dashboardUnitCostWei) : qmoosa_crosschain_dashboardMint st amt val = none := by
  unfold qmoosa_crosschain_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_crosschain_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_crosschain_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_crosschain_dashboardAcceptOwner]
end LeanVerify
