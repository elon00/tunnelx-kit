import LeanVerify.Invariants
namespace LeanVerify
theorem tunnelx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tunnelx_kitMint st amt val = none := by
  simp [tunnelx_kitMint, hLock]

theorem tunnelx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tunnelx_kitUnitCostWei) : tunnelx_kitMint st amt val = none := by
  unfold tunnelx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem tunnelx_kit_zero_owner_rejected (st : ContractState) :
    tunnelx_kitAcceptOwner st 0 = none := by
  simp [tunnelx_kitAcceptOwner]
end LeanVerify
