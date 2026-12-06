import LeanVerify.Transitions
namespace LeanVerify
def prunex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prunex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
