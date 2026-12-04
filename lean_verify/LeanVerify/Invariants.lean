import LeanVerify.Transitions
namespace LeanVerify
def sramSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sramMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
