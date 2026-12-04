-- Grounded in tpmguard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tpmguardUnitCostWei : Nat := 100000
def tpmguardMaxCap : Nat := 10000
def tpmguardDecimals : Nat := 18
inductive TpmguardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
