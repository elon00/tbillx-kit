import LeanVerify.Transitions
namespace LeanVerify
def tbillx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tbillx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
