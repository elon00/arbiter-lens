import LeanVerify.Invariants
namespace LeanVerify
theorem arbiter_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arbiter_lensMint st amt val = none := by
  simp [arbiter_lensMint, hLock]

theorem arbiter_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arbiter_lensUnitCostWei) : arbiter_lensMint st amt val = none := by
  unfold arbiter_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem arbiter_lens_zero_owner_rejected (st : ContractState) :
    arbiter_lensAcceptOwner st 0 = none := by
  simp [arbiter_lensAcceptOwner]
end LeanVerify
