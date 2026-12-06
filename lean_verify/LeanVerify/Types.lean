-- Grounded in retina-photoreceptor-grid (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def retina_photoreceptor_gridUnitCostWei : Nat := 100000
def retina_photoreceptor_gridMaxCap : Nat := 10000
def retina_photoreceptor_gridDecimals : Nat := 18
inductive RetinaPhotoreceptorGridErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
