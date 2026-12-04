import LeanVerify.Invariants
namespace LeanVerify
theorem poem_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poemMint st amt val = none := by
  simp [poemMint, hLock]

theorem poem_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poemUnitCostWei) : poemMint st amt val = none := by
  unfold poemMint
  simp [Nat.not_le_of_lt hUnder]

theorem poem_zero_owner_rejected (st : ContractState) :
    poemAcceptOwner st 0 = none := by
  simp [poemAcceptOwner]
end LeanVerify
