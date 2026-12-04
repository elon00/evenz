import LeanVerify.Invariants
namespace LeanVerify
theorem evenz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evenzMint st amt val = none := by
  simp [evenzMint, hLock]

theorem evenz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evenzUnitCostWei) : evenzMint st amt val = none := by
  unfold evenzMint
  simp [Nat.not_le_of_lt hUnder]

theorem evenz_zero_owner_rejected (st : ContractState) :
    evenzAcceptOwner st 0 = none := by
  simp [evenzAcceptOwner]
end LeanVerify
