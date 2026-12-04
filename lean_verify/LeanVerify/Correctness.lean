import LeanVerify.Security
namespace LeanVerify
theorem sram_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sramMint st amt val = some st') :
    st'.totalSupply <= sramMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sramMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sram_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sramMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sramMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
