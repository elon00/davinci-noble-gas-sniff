import LeanVerify.Invariants
namespace LeanVerify
theorem davinci_noble_gas_sniff_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : davinci_noble_gas_sniffMint st amt val = none := by
  simp [davinci_noble_gas_sniffMint, hLock]

theorem davinci_noble_gas_sniff_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * davinci_noble_gas_sniffUnitCostWei) : davinci_noble_gas_sniffMint st amt val = none := by
  unfold davinci_noble_gas_sniffMint
  simp [Nat.not_le_of_lt hUnder]

theorem davinci_noble_gas_sniff_zero_owner_rejected (st : ContractState) :
    davinci_noble_gas_sniffAcceptOwner st 0 = none := by
  simp [davinci_noble_gas_sniffAcceptOwner]
end LeanVerify
