import LeanVerify.Correctness
namespace LeanVerify
def muonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (muonMint muonInit 2 (2 * muonUnitCostWei)).isSome = true := by decide
example : muonMint { muonInit with locked := 2 } 1 muonUnitCostWei = none := by decide
example : muonAcceptOwner muonInit 0 = none := by decide
end LeanVerify
