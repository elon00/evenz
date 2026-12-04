import LeanVerify.Transitions
namespace LeanVerify
def evenzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evenzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
