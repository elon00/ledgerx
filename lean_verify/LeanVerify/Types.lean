-- Grounded in ledgerx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ledgerxUnitCostWei : Nat := 100000
def ledgerxMaxCap : Nat := 10000
def ledgerxDecimals : Nat := 18
inductive LedgerxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
