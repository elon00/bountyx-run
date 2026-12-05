import LeanVerify.Correctness
namespace LeanVerify
def bountyx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bountyx_runMint bountyx_runInit 2 (2 * bountyx_runUnitCostWei)).isSome = true := by decide
example : bountyx_runMint { bountyx_runInit with locked := 2 } 1 bountyx_runUnitCostWei = none := by decide
example : bountyx_runAcceptOwner bountyx_runInit 0 = none := by decide
end LeanVerify
