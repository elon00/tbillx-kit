import LeanVerify.Correctness
namespace LeanVerify
def tbillx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tbillx_kitMint tbillx_kitInit 2 (2 * tbillx_kitUnitCostWei)).isSome = true := by decide
example : tbillx_kitMint { tbillx_kitInit with locked := 2 } 1 tbillx_kitUnitCostWei = none := by decide
example : tbillx_kitAcceptOwner tbillx_kitInit 0 = none := by decide
end LeanVerify
