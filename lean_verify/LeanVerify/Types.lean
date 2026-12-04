-- Grounded in meowx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meowxUnitCostWei : Nat := 1
def meowxMaxCap : Nat := 10000
def meowxDecimals : Nat := 9
inductive MeowxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
