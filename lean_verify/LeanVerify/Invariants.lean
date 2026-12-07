import LeanVerify.Transitions
namespace LeanVerify
def davinci_noble_gas_sniffSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= davinci_noble_gas_sniffMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
