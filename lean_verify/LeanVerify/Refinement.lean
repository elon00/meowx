import LeanVerify.Correctness
namespace LeanVerify
def meowxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meowxMint meowxInit 2 (2 * meowxUnitCostWei)).isSome = true := by decide
example : meowxMint { meowxInit with locked := 2 } 1 meowxUnitCostWei = none := by decide
example : meowxAcceptOwner meowxInit 0 = none := by decide
end LeanVerify
