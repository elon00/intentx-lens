-- Grounded in intentx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intentx_lensUnitCostWei : Nat := 100000
def intentx_lensMaxCap : Nat := 10000
def intentx_lensDecimals : Nat := 18
inductive IntentxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
