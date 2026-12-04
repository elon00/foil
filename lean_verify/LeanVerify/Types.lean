-- Grounded in foil (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def foilUnitCostWei : Nat := 1
def foilMaxCap : Nat := 10000
def foilDecimals : Nat := 9
inductive FoilErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
