import LeanVerify.Correctness
namespace LeanVerify
def intentx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (intentx_lensMint intentx_lensInit 2 (2 * intentx_lensUnitCostWei)).isSome = true := by decide
example : intentx_lensMint { intentx_lensInit with locked := 2 } 1 intentx_lensUnitCostWei = none := by decide
example : intentx_lensAcceptOwner intentx_lensInit 0 = none := by decide
end LeanVerify
