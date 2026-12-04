import LeanVerify.Correctness
namespace LeanVerify
def poemInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poemMint poemInit 2 (2 * poemUnitCostWei)).isSome = true := by decide
example : poemMint { poemInit with locked := 2 } 1 poemUnitCostWei = none := by decide
example : poemAcceptOwner poemInit 0 = none := by decide
end LeanVerify
