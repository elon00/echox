import LeanVerify.Correctness
namespace LeanVerify
def echoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (echoxMint echoxInit 2 (2 * echoxUnitCostWei)).isSome = true := by decide
example : echoxMint { echoxInit with locked := 2 } 1 echoxUnitCostWei = none := by decide
example : echoxAcceptOwner echoxInit 0 = none := by decide
end LeanVerify
