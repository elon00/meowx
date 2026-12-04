import LeanVerify.Invariants
namespace LeanVerify
theorem meowx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meowxMint st amt val = none := by
  simp [meowxMint, hLock]

theorem meowx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meowxUnitCostWei) : meowxMint st amt val = none := by
  unfold meowxMint
  simp [Nat.not_le_of_lt hUnder]

theorem meowx_zero_owner_rejected (st : ContractState) :
    meowxAcceptOwner st 0 = none := by
  simp [meowxAcceptOwner]
end LeanVerify
