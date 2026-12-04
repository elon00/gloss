import LeanVerify.Invariants
namespace LeanVerify
theorem gloss_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : glossMint st amt val = none := by
  simp [glossMint, hLock]

theorem gloss_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * glossUnitCostWei) : glossMint st amt val = none := by
  unfold glossMint
  simp [Nat.not_le_of_lt hUnder]

theorem gloss_zero_owner_rejected (st : ContractState) :
    glossAcceptOwner st 0 = none := by
  simp [glossAcceptOwner]
end LeanVerify
