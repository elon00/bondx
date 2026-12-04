import LeanVerify.Security
namespace LeanVerify
theorem bondx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bondxMint st amt val = some st') :
    st'.totalSupply <= bondxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bondxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bondx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bondxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bondxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
