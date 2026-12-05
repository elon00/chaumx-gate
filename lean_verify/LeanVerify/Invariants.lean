import LeanVerify.Transitions
namespace LeanVerify
def chaumx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chaumx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
