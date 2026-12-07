import LeanVerify.Correctness
namespace LeanVerify
def hermes_ultrafast_courierInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hermes_ultrafast_courierMint hermes_ultrafast_courierInit 2 (2 * hermes_ultrafast_courierUnitCostWei)).isSome = true := by decide
example : hermes_ultrafast_courierMint { hermes_ultrafast_courierInit with locked := 2 } 1 hermes_ultrafast_courierUnitCostWei = none := by decide
example : hermes_ultrafast_courierAcceptOwner hermes_ultrafast_courierInit 0 = none := by decide
end LeanVerify
