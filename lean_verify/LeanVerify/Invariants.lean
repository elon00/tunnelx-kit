import LeanVerify.Transitions
namespace LeanVerify
def tunnelx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tunnelx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
