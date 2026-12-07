import LeanVerify.Invariants
namespace LeanVerify
theorem waymo_lidar_fusion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : waymo_lidar_fusionMint st amt val = none := by
  simp [waymo_lidar_fusionMint, hLock]

theorem waymo_lidar_fusion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * waymo_lidar_fusionUnitCostWei) : waymo_lidar_fusionMint st amt val = none := by
  unfold waymo_lidar_fusionMint
  simp [Nat.not_le_of_lt hUnder]

theorem waymo_lidar_fusion_zero_owner_rejected (st : ContractState) :
    waymo_lidar_fusionAcceptOwner st 0 = none := by
  simp [waymo_lidar_fusionAcceptOwner]
end LeanVerify
