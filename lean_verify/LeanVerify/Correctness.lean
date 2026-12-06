import LeanVerify.Security
namespace LeanVerify
theorem waymo_lidar_fusion_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : waymo_lidar_fusionMint st amt val = some st') :
    st'.totalSupply <= waymo_lidar_fusionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold waymo_lidar_fusionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem waymo_lidar_fusion_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : waymo_lidar_fusionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold waymo_lidar_fusionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
