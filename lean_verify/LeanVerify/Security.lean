import LeanVerify.Invariants
namespace LeanVerify
theorem hermes_ultrafast_courier_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hermes_ultrafast_courierMint st amt val = none := by
  simp [hermes_ultrafast_courierMint, hLock]

theorem hermes_ultrafast_courier_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hermes_ultrafast_courierUnitCostWei) : hermes_ultrafast_courierMint st amt val = none := by
  unfold hermes_ultrafast_courierMint
  simp [Nat.not_le_of_lt hUnder]

theorem hermes_ultrafast_courier_zero_owner_rejected (st : ContractState) :
    hermes_ultrafast_courierAcceptOwner st 0 = none := by
  simp [hermes_ultrafast_courierAcceptOwner]
end LeanVerify
