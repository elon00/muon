import LeanVerify.Security
namespace LeanVerify
theorem muon_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : muonMint st amt val = some st') :
    st'.totalSupply <= muonMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold muonMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem muon_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : muonMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold muonMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
