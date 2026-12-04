import LeanVerify.Correctness
namespace LeanVerify
def batcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (batcherMint batcherInit 2 (2 * batcherUnitCostWei)).isSome = true := by decide
example : batcherMint { batcherInit with locked := 2 } 1 batcherUnitCostWei = none := by decide
example : batcherAcceptOwner batcherInit 0 = none := by decide
end LeanVerify
