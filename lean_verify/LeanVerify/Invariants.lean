import LeanVerify.Transitions
namespace LeanVerify
def bountyx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bountyx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
