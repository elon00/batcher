-- Grounded in batcher (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def batcherUnitCostWei : Nat := 100000
def batcherMaxCap : Nat := 10000
def batcherDecimals : Nat := 18
inductive BatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
