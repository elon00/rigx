import LeanVerify.Correctness
namespace LeanVerify
def rigxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rigxMint rigxInit 2 (2 * rigxUnitCostWei)).isSome = true := by decide
example : rigxMint { rigxInit with locked := 2 } 1 rigxUnitCostWei = none := by decide
example : rigxAcceptOwner rigxInit 0 = none := by decide
end LeanVerify
