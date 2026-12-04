import LeanVerify.Correctness
namespace LeanVerify
def glossInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (glossMint glossInit 2 (2 * glossUnitCostWei)).isSome = true := by decide
example : glossMint { glossInit with locked := 2 } 1 glossUnitCostWei = none := by decide
example : glossAcceptOwner glossInit 0 = none := by decide
end LeanVerify
