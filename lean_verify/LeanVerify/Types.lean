-- Grounded in enclavex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def enclavexUnitCostWei : Nat := 100000
def enclavexMaxCap : Nat := 10000
def enclavexDecimals : Nat := 18
inductive EnclavexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
