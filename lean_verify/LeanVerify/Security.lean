import LeanVerify.Invariants
namespace LeanVerify
theorem tpmguard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tpmguardMint st amt val = none := by
  simp [tpmguardMint, hLock]

theorem tpmguard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tpmguardUnitCostWei) : tpmguardMint st amt val = none := by
  unfold tpmguardMint
  simp [Nat.not_le_of_lt hUnder]

theorem tpmguard_zero_owner_rejected (st : ContractState) :
    tpmguardAcceptOwner st 0 = none := by
  simp [tpmguardAcceptOwner]
end LeanVerify
