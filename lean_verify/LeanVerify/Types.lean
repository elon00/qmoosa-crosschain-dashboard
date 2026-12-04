-- Grounded in qmoosa-crosschain-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_crosschain_dashboardUnitCostWei : Nat := 100000
def qmoosa_crosschain_dashboardMaxCap : Nat := 10000
def qmoosa_crosschain_dashboardDecimals : Nat := 18
inductive QmoosaCrosschainDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
