import LeanVerify.Security
namespace LeanVerify
theorem retina_photoreceptor_grid_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : retina_photoreceptor_gridMint st amt val = some st') :
    st'.totalSupply <= retina_photoreceptor_gridMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold retina_photoreceptor_gridMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem retina_photoreceptor_grid_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : retina_photoreceptor_gridMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold retina_photoreceptor_gridMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
