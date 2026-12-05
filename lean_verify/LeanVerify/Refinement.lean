import LeanVerify.Correctness
namespace LeanVerify
def stokesInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stokesMint stokesInit 2 (2 * stokesUnitCostWei)).isSome = true := by decide
example : stokesMint { stokesInit with locked := 2 } 1 stokesUnitCostWei = none := by decide
example : stokesAcceptOwner stokesInit 0 = none := by decide
end LeanVerify
