-- Grounded in evenz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evenzUnitCostWei : Nat := 1
def evenzMaxCap : Nat := 10000
def evenzDecimals : Nat := 9
inductive EvenzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
