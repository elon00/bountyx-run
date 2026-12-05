import LeanVerify.Invariants
namespace LeanVerify
theorem bountyx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bountyx_runMint st amt val = none := by
  simp [bountyx_runMint, hLock]

theorem bountyx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bountyx_runUnitCostWei) : bountyx_runMint st amt val = none := by
  unfold bountyx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem bountyx_run_zero_owner_rejected (st : ContractState) :
    bountyx_runAcceptOwner st 0 = none := by
  simp [bountyx_runAcceptOwner]
end LeanVerify
