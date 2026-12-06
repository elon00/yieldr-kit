-- Grounded in yieldr-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldr_kitUnitCostWei : Nat := 100000
def yieldr_kitMaxCap : Nat := 10000
def yieldr_kitDecimals : Nat := 18
inductive YieldrKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
