import LeanVerify.Transitions
namespace LeanVerify
def somnia_dreamdex_vamm_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_dreamdex_vamm_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
