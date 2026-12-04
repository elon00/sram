import LeanVerify.Correctness
namespace LeanVerify
def sramInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sramMint sramInit 2 (2 * sramUnitCostWei)).isSome = true := by decide
example : sramMint { sramInit with locked := 2 } 1 sramUnitCostWei = none := by decide
example : sramAcceptOwner sramInit 0 = none := by decide
end LeanVerify
