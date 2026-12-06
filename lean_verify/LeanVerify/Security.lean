import LeanVerify.Invariants
namespace LeanVerify
theorem sensorx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sensorx_lensMint st amt val = none := by
  simp [sensorx_lensMint, hLock]

theorem sensorx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sensorx_lensUnitCostWei) : sensorx_lensMint st amt val = none := by
  unfold sensorx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem sensorx_lens_zero_owner_rejected (st : ContractState) :
    sensorx_lensAcceptOwner st 0 = none := by
  simp [sensorx_lensAcceptOwner]
end LeanVerify
