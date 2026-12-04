-- Grounded in poem (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poemUnitCostWei : Nat := 1
def poemMaxCap : Nat := 10000
def poemDecimals : Nat := 9
inductive PoemErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
