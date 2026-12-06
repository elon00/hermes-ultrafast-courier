import LeanVerify.Transitions
namespace LeanVerify
def hermes_ultrafast_courierSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hermes_ultrafast_courierMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
