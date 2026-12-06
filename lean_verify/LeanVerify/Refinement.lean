import LeanVerify.Correctness
namespace LeanVerify
def tunnelx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tunnelx_kitMint tunnelx_kitInit 2 (2 * tunnelx_kitUnitCostWei)).isSome = true := by decide
example : tunnelx_kitMint { tunnelx_kitInit with locked := 2 } 1 tunnelx_kitUnitCostWei = none := by decide
example : tunnelx_kitAcceptOwner tunnelx_kitInit 0 = none := by decide
end LeanVerify
