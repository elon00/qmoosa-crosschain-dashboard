import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_crosschain_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_crosschain_dashboardMint qmoosa_crosschain_dashboardInit 2 (2 * qmoosa_crosschain_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_crosschain_dashboardMint { qmoosa_crosschain_dashboardInit with locked := 2 } 1 qmoosa_crosschain_dashboardUnitCostWei = none := by decide
example : qmoosa_crosschain_dashboardAcceptOwner qmoosa_crosschain_dashboardInit 0 = none := by decide
end LeanVerify
