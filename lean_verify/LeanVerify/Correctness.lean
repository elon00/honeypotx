import LeanVerify.Security
namespace LeanVerify
theorem honeypotx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : honeypotxMint st amt val = some st') :
    st'.totalSupply <= honeypotxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold honeypotxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem honeypotx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : honeypotxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold honeypotxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
