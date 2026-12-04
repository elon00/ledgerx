import LeanVerify.Invariants
namespace LeanVerify
theorem ledgerx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ledgerxMint st amt val = none := by
  simp [ledgerxMint, hLock]

theorem ledgerx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ledgerxUnitCostWei) : ledgerxMint st amt val = none := by
  unfold ledgerxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ledgerx_zero_owner_rejected (st : ContractState) :
    ledgerxAcceptOwner st 0 = none := by
  simp [ledgerxAcceptOwner]
end LeanVerify
