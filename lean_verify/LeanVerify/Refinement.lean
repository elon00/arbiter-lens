import LeanVerify.Correctness
namespace LeanVerify
def arbiter_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arbiter_lensMint arbiter_lensInit 2 (2 * arbiter_lensUnitCostWei)).isSome = true := by decide
example : arbiter_lensMint { arbiter_lensInit with locked := 2 } 1 arbiter_lensUnitCostWei = none := by decide
example : arbiter_lensAcceptOwner arbiter_lensInit 0 = none := by decide
end LeanVerify
