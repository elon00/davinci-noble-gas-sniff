import LeanVerify.Security
namespace LeanVerify
theorem davinci_noble_gas_sniff_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : davinci_noble_gas_sniffMint st amt val = some st') :
    st'.totalSupply <= davinci_noble_gas_sniffMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold davinci_noble_gas_sniffMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem davinci_noble_gas_sniff_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : davinci_noble_gas_sniffMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold davinci_noble_gas_sniffMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
