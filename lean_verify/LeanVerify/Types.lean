-- Grounded in arbiter-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arbiter_lensUnitCostWei : Nat := 100000
def arbiter_lensMaxCap : Nat := 10000
def arbiter_lensDecimals : Nat := 18
inductive ArbiterLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
