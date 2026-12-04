import LeanVerify.Correctness
namespace LeanVerify
def enclavexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enclavexMint enclavexInit 2 (2 * enclavexUnitCostWei)).isSome = true := by decide
example : enclavexMint { enclavexInit with locked := 2 } 1 enclavexUnitCostWei = none := by decide
example : enclavexAcceptOwner enclavexInit 0 = none := by decide
end LeanVerify
