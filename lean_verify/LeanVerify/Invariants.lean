import LeanVerify.Transitions
namespace LeanVerify
def retina_photoreceptor_gridSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= retina_photoreceptor_gridMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
