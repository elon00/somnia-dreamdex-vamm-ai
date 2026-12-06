-- Grounded in somnia-dreamdex-vamm-ai (contracts/SOMVAMMProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_dreamdex_vamm_aiUnitCostWei : Nat := 100000
def somnia_dreamdex_vamm_aiMaxCap : Nat := 10000
def somnia_dreamdex_vamm_aiDecimals : Nat := 9
inductive SomniaDreamdexVammAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
