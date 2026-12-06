import LeanVerify.Correctness
namespace LeanVerify
def retina_photoreceptor_gridInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (retina_photoreceptor_gridMint retina_photoreceptor_gridInit 2 (2 * retina_photoreceptor_gridUnitCostWei)).isSome = true := by decide
example : retina_photoreceptor_gridMint { retina_photoreceptor_gridInit with locked := 2 } 1 retina_photoreceptor_gridUnitCostWei = none := by decide
example : retina_photoreceptor_gridAcceptOwner retina_photoreceptor_gridInit 0 = none := by decide
end LeanVerify
