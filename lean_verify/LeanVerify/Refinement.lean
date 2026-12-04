import LeanVerify.Correctness
namespace LeanVerify
def bondxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bondxMint bondxInit 2 (2 * bondxUnitCostWei)).isSome = true := by decide
example : bondxMint { bondxInit with locked := 2 } 1 bondxUnitCostWei = none := by decide
example : bondxAcceptOwner bondxInit 0 = none := by decide
end LeanVerify
