import LeanVerify.Transitions
namespace LeanVerify
def sensorx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sensorx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
