import LeanVerify.Invariants
namespace LeanVerify
theorem sram_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sramMint st amt val = none := by
  simp [sramMint, hLock]

theorem sram_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sramUnitCostWei) : sramMint st amt val = none := by
  unfold sramMint
  simp [Nat.not_le_of_lt hUnder]

theorem sram_zero_owner_rejected (st : ContractState) :
    sramAcceptOwner st 0 = none := by
  simp [sramAcceptOwner]
end LeanVerify
