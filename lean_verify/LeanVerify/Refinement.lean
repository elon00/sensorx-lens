import LeanVerify.Correctness
namespace LeanVerify
def sensorx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sensorx_lensMint sensorx_lensInit 2 (2 * sensorx_lensUnitCostWei)).isSome = true := by decide
example : sensorx_lensMint { sensorx_lensInit with locked := 2 } 1 sensorx_lensUnitCostWei = none := by decide
example : sensorx_lensAcceptOwner sensorx_lensInit 0 = none := by decide
end LeanVerify
