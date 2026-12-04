import LeanVerify.Correctness
namespace LeanVerify
def ledgerxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ledgerxMint ledgerxInit 2 (2 * ledgerxUnitCostWei)).isSome = true := by decide
example : ledgerxMint { ledgerxInit with locked := 2 } 1 ledgerxUnitCostWei = none := by decide
example : ledgerxAcceptOwner ledgerxInit 0 = none := by decide
end LeanVerify
