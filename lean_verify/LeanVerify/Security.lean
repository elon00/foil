import LeanVerify.Invariants
namespace LeanVerify
theorem foil_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : foilMint st amt val = none := by
  simp [foilMint, hLock]

theorem foil_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * foilUnitCostWei) : foilMint st amt val = none := by
  unfold foilMint
  simp [Nat.not_le_of_lt hUnder]

theorem foil_zero_owner_rejected (st : ContractState) :
    foilAcceptOwner st 0 = none := by
  simp [foilAcceptOwner]
end LeanVerify
