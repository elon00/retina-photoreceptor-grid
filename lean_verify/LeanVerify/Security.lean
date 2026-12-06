import LeanVerify.Invariants
namespace LeanVerify
theorem retina_photoreceptor_grid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : retina_photoreceptor_gridMint st amt val = none := by
  simp [retina_photoreceptor_gridMint, hLock]

theorem retina_photoreceptor_grid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * retina_photoreceptor_gridUnitCostWei) : retina_photoreceptor_gridMint st amt val = none := by
  unfold retina_photoreceptor_gridMint
  simp [Nat.not_le_of_lt hUnder]

theorem retina_photoreceptor_grid_zero_owner_rejected (st : ContractState) :
    retina_photoreceptor_gridAcceptOwner st 0 = none := by
  simp [retina_photoreceptor_gridAcceptOwner]
end LeanVerify
