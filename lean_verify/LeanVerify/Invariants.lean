import LeanVerify.Transitions
namespace LeanVerify
def batcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= batcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
