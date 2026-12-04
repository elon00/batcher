import LeanVerify.Invariants
namespace LeanVerify
theorem batcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : batcherMint st amt val = none := by
  simp [batcherMint, hLock]

theorem batcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * batcherUnitCostWei) : batcherMint st amt val = none := by
  unfold batcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem batcher_zero_owner_rejected (st : ContractState) :
    batcherAcceptOwner st 0 = none := by
  simp [batcherAcceptOwner]
end LeanVerify
