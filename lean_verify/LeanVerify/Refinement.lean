import LeanVerify.Correctness
namespace LeanVerify
def davinci_noble_gas_sniffInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (davinci_noble_gas_sniffMint davinci_noble_gas_sniffInit 2 (2 * davinci_noble_gas_sniffUnitCostWei)).isSome = true := by decide
example : davinci_noble_gas_sniffMint { davinci_noble_gas_sniffInit with locked := 2 } 1 davinci_noble_gas_sniffUnitCostWei = none := by decide
example : davinci_noble_gas_sniffAcceptOwner davinci_noble_gas_sniffInit 0 = none := by decide
end LeanVerify
