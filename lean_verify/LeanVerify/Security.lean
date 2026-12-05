import LeanVerify.Invariants
namespace LeanVerify
theorem prunex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prunex_runMint st amt val = none := by
  simp [prunex_runMint, hLock]

theorem prunex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prunex_runUnitCostWei) : prunex_runMint st amt val = none := by
  unfold prunex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem prunex_run_zero_owner_rejected (st : ContractState) :
    prunex_runAcceptOwner st 0 = none := by
  simp [prunex_runAcceptOwner]
end LeanVerify
