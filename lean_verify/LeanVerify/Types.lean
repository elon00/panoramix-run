-- Grounded in panoramix-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def panoramix_runUnitCostWei : Nat := 100000
def panoramix_runMaxCap : Nat := 10000
def panoramix_runDecimals : Nat := 18
inductive PanoramixRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
