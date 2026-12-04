import LeanVerify.Security
namespace LeanVerify
theorem enclavex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : enclavexMint st amt val = some st') :
    st'.totalSupply <= enclavexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold enclavexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem enclavex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : enclavexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold enclavexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
