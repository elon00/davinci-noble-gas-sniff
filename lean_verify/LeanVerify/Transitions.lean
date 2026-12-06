import LeanVerify.State
namespace LeanVerify
def davinci_noble_gas_sniffMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * davinci_noble_gas_sniffUnitCostWei then none
  else if st.totalSupply + amount > davinci_noble_gas_sniffMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def davinci_noble_gas_sniffAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
