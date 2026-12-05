import LeanVerify.Transitions
namespace LeanVerify
def actorx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= actorx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
