import LeanVerify.Correctness
namespace LeanVerify
def evenzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evenzMint evenzInit 2 (2 * evenzUnitCostWei)).isSome = true := by decide
example : evenzMint { evenzInit with locked := 2 } 1 evenzUnitCostWei = none := by decide
example : evenzAcceptOwner evenzInit 0 = none := by decide
end LeanVerify
