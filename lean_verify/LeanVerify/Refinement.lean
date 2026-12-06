import LeanVerify.Correctness
namespace LeanVerify
def veribuild_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veribuild_kitMint veribuild_kitInit 2 (2 * veribuild_kitUnitCostWei)).isSome = true := by decide
example : veribuild_kitMint { veribuild_kitInit with locked := 2 } 1 veribuild_kitUnitCostWei = none := by decide
example : veribuild_kitAcceptOwner veribuild_kitInit 0 = none := by decide
end LeanVerify
