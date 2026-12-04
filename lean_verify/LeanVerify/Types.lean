-- Grounded in echox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def echoxUnitCostWei : Nat := 1
def echoxMaxCap : Nat := 10000
def echoxDecimals : Nat := 9
inductive EchoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
