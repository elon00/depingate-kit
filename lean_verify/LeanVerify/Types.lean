-- Grounded in depingate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def depingate_kitUnitCostWei : Nat := 100000
def depingate_kitMaxCap : Nat := 10000
def depingate_kitDecimals : Nat := 18
inductive DepingateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
