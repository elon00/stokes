import LeanVerify.Invariants
namespace LeanVerify
theorem stokes_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stokesMint st amt val = none := by
  simp [stokesMint, hLock]

theorem stokes_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stokesUnitCostWei) : stokesMint st amt val = none := by
  unfold stokesMint
  simp [Nat.not_le_of_lt hUnder]

theorem stokes_zero_owner_rejected (st : ContractState) :
    stokesAcceptOwner st 0 = none := by
  simp [stokesAcceptOwner]
end LeanVerify
