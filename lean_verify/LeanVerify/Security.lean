import LeanVerify.Invariants
namespace LeanVerify
theorem panoramix_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panoramix_runMint st amt val = none := by
  simp [panoramix_runMint, hLock]

theorem panoramix_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panoramix_runUnitCostWei) : panoramix_runMint st amt val = none := by
  unfold panoramix_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem panoramix_run_zero_owner_rejected (st : ContractState) :
    panoramix_runAcceptOwner st 0 = none := by
  simp [panoramix_runAcceptOwner]
end LeanVerify
