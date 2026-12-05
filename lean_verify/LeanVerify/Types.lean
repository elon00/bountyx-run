-- Grounded in bountyx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bountyx_runUnitCostWei : Nat := 100000
def bountyx_runMaxCap : Nat := 10000
def bountyx_runDecimals : Nat := 18
inductive BountyxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
