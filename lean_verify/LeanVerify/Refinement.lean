import LeanVerify.Correctness
namespace LeanVerify
def chaumx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chaumx_gateMint chaumx_gateInit 2 (2 * chaumx_gateUnitCostWei)).isSome = true := by decide
example : chaumx_gateMint { chaumx_gateInit with locked := 2 } 1 chaumx_gateUnitCostWei = none := by decide
example : chaumx_gateAcceptOwner chaumx_gateInit 0 = none := by decide
end LeanVerify
