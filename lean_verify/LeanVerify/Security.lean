import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_dreamdex_vamm_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_dreamdex_vamm_aiMint st amt val = none := by
  simp [somnia_dreamdex_vamm_aiMint, hLock]

theorem somnia_dreamdex_vamm_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_dreamdex_vamm_aiUnitCostWei) : somnia_dreamdex_vamm_aiMint st amt val = none := by
  unfold somnia_dreamdex_vamm_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_dreamdex_vamm_ai_zero_owner_rejected (st : ContractState) :
    somnia_dreamdex_vamm_aiAcceptOwner st 0 = none := by
  simp [somnia_dreamdex_vamm_aiAcceptOwner]
end LeanVerify
