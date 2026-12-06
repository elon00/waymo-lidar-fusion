-- Grounded in waymo-lidar-fusion (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def waymo_lidar_fusionUnitCostWei : Nat := 100000
def waymo_lidar_fusionMaxCap : Nat := 10000
def waymo_lidar_fusionDecimals : Nat := 18
inductive WaymoLidarFusionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
