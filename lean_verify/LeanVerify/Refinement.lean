import LeanVerify.Correctness
namespace LeanVerify
def nanopay_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanopay_gateMint nanopay_gateInit 2 (2 * nanopay_gateUnitCostWei)).isSome = true := by decide
example : nanopay_gateMint { nanopay_gateInit with locked := 2 } 1 nanopay_gateUnitCostWei = none := by decide
example : nanopay_gateAcceptOwner nanopay_gateInit 0 = none := by decide
end LeanVerify
