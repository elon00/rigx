-- Grounded in rigx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rigxUnitCostWei : Nat := 1
def rigxMaxCap : Nat := 10000
def rigxDecimals : Nat := 9
inductive RigxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
