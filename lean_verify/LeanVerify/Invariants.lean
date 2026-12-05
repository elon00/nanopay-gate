import LeanVerify.Transitions
namespace LeanVerify
def nanopay_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanopay_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
