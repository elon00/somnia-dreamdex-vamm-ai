import LeanVerify.Correctness
namespace LeanVerify
def somnia_dreamdex_vamm_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_dreamdex_vamm_aiMint somnia_dreamdex_vamm_aiInit 2 (2 * somnia_dreamdex_vamm_aiUnitCostWei)).isSome = true := by decide
example : somnia_dreamdex_vamm_aiMint { somnia_dreamdex_vamm_aiInit with locked := 2 } 1 somnia_dreamdex_vamm_aiUnitCostWei = none := by decide
example : somnia_dreamdex_vamm_aiAcceptOwner somnia_dreamdex_vamm_aiInit 0 = none := by decide
end LeanVerify
