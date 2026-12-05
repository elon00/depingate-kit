import LeanVerify.Correctness
namespace LeanVerify
def depingate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (depingate_kitMint depingate_kitInit 2 (2 * depingate_kitUnitCostWei)).isSome = true := by decide
example : depingate_kitMint { depingate_kitInit with locked := 2 } 1 depingate_kitUnitCostWei = none := by decide
example : depingate_kitAcceptOwner depingate_kitInit 0 = none := by decide
end LeanVerify
