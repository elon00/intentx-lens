import LeanVerify.Invariants
namespace LeanVerify
theorem intentx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : intentx_lensMint st amt val = none := by
  simp [intentx_lensMint, hLock]

theorem intentx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * intentx_lensUnitCostWei) : intentx_lensMint st amt val = none := by
  unfold intentx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem intentx_lens_zero_owner_rejected (st : ContractState) :
    intentx_lensAcceptOwner st 0 = none := by
  simp [intentx_lensAcceptOwner]
end LeanVerify
