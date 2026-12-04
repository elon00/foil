import LeanVerify.Correctness
namespace LeanVerify
def foilInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (foilMint foilInit 2 (2 * foilUnitCostWei)).isSome = true := by decide
example : foilMint { foilInit with locked := 2 } 1 foilUnitCostWei = none := by decide
example : foilAcceptOwner foilInit 0 = none := by decide
end LeanVerify
