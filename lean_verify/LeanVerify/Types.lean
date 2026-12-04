-- Grounded in gloss (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def glossUnitCostWei : Nat := 1
def glossMaxCap : Nat := 10000
def glossDecimals : Nat := 9
inductive GlossErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
