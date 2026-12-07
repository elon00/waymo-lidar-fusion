import LeanVerify.Transitions
namespace LeanVerify
def waymo_lidar_fusionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= waymo_lidar_fusionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
