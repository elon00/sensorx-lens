-- Grounded in sensorx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sensorx_lensUnitCostWei : Nat := 100000
def sensorx_lensMaxCap : Nat := 10000
def sensorx_lensDecimals : Nat := 18
inductive SensorxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
