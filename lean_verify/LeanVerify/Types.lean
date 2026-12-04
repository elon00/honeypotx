-- Grounded in honeypotx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def honeypotxUnitCostWei : Nat := 100000
def honeypotxMaxCap : Nat := 10000
def honeypotxDecimals : Nat := 18
inductive HoneypotxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
