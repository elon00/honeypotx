import LeanVerify.Correctness
namespace LeanVerify
def honeypotxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (honeypotxMint honeypotxInit 2 (2 * honeypotxUnitCostWei)).isSome = true := by decide
example : honeypotxMint { honeypotxInit with locked := 2 } 1 honeypotxUnitCostWei = none := by decide
example : honeypotxAcceptOwner honeypotxInit 0 = none := by decide
end LeanVerify
