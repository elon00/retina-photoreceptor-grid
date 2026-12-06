import LeanVerify.State
namespace LeanVerify
def retina_photoreceptor_gridMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * retina_photoreceptor_gridUnitCostWei then none
  else if st.totalSupply + amount > retina_photoreceptor_gridMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def retina_photoreceptor_gridAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
