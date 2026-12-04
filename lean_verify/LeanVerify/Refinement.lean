import LeanVerify.Correctness
namespace LeanVerify
def maskxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (maskxMint maskxInit 2 (2 * maskxUnitCostWei)).isSome = true := by decide
example : maskxMint { maskxInit with locked := 2 } 1 maskxUnitCostWei = none := by decide
example : maskxAcceptOwner maskxInit 0 = none := by decide
end LeanVerify
