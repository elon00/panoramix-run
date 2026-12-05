import LeanVerify.Correctness
namespace LeanVerify
def panoramix_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (panoramix_runMint panoramix_runInit 2 (2 * panoramix_runUnitCostWei)).isSome = true := by decide
example : panoramix_runMint { panoramix_runInit with locked := 2 } 1 panoramix_runUnitCostWei = none := by decide
example : panoramix_runAcceptOwner panoramix_runInit 0 = none := by decide
end LeanVerify
