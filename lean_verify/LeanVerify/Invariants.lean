import LeanVerify.Transitions
namespace LeanVerify
def echoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= echoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
