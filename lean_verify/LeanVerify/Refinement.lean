import LeanVerify.Correctness
namespace LeanVerify
def waymo_lidar_fusionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (waymo_lidar_fusionMint waymo_lidar_fusionInit 2 (2 * waymo_lidar_fusionUnitCostWei)).isSome = true := by decide
example : waymo_lidar_fusionMint { waymo_lidar_fusionInit with locked := 2 } 1 waymo_lidar_fusionUnitCostWei = none := by decide
example : waymo_lidar_fusionAcceptOwner waymo_lidar_fusionInit 0 = none := by decide
end LeanVerify
