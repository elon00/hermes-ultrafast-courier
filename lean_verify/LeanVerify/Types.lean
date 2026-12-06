-- Grounded in hermes-ultrafast-courier (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hermes_ultrafast_courierUnitCostWei : Nat := 100000
def hermes_ultrafast_courierMaxCap : Nat := 10000
def hermes_ultrafast_courierDecimals : Nat := 18
inductive HermesUltrafastCourierErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
