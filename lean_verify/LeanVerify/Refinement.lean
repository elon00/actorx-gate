import LeanVerify.Correctness
namespace LeanVerify
def actorx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (actorx_gateMint actorx_gateInit 2 (2 * actorx_gateUnitCostWei)).isSome = true := by decide
example : actorx_gateMint { actorx_gateInit with locked := 2 } 1 actorx_gateUnitCostWei = none := by decide
example : actorx_gateAcceptOwner actorx_gateInit 0 = none := by decide
end LeanVerify
