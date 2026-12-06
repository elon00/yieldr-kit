import LeanVerify.Correctness
namespace LeanVerify
def yieldr_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldr_kitMint yieldr_kitInit 2 (2 * yieldr_kitUnitCostWei)).isSome = true := by decide
example : yieldr_kitMint { yieldr_kitInit with locked := 2 } 1 yieldr_kitUnitCostWei = none := by decide
example : yieldr_kitAcceptOwner yieldr_kitInit 0 = none := by decide
end LeanVerify
