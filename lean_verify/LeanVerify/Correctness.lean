import LeanVerify.Security
namespace LeanVerify
theorem prunella_accentor_tuner_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : prunella_accentor_tunerMint st amt val = some st') :
    st'.totalSupply <= prunella_accentor_tunerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold prunella_accentor_tunerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem prunella_accentor_tuner_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : prunella_accentor_tunerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold prunella_accentor_tunerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
