import LeanVerify.Invariants
namespace LeanVerify
theorem honeypotx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : honeypotxMint st amt val = none := by
  simp [honeypotxMint, hLock]

theorem honeypotx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * honeypotxUnitCostWei) : honeypotxMint st amt val = none := by
  unfold honeypotxMint
  simp [Nat.not_le_of_lt hUnder]

theorem honeypotx_zero_owner_rejected (st : ContractState) :
    honeypotxAcceptOwner st 0 = none := by
  simp [honeypotxAcceptOwner]
end LeanVerify
