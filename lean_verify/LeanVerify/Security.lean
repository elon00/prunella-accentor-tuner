import LeanVerify.Invariants
namespace LeanVerify
theorem prunella_accentor_tuner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prunella_accentor_tunerMint st amt val = none := by
  simp [prunella_accentor_tunerMint, hLock]

theorem prunella_accentor_tuner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prunella_accentor_tunerUnitCostWei) : prunella_accentor_tunerMint st amt val = none := by
  unfold prunella_accentor_tunerMint
  simp [Nat.not_le_of_lt hUnder]

theorem prunella_accentor_tuner_zero_owner_rejected (st : ContractState) :
    prunella_accentor_tunerAcceptOwner st 0 = none := by
  simp [prunella_accentor_tunerAcceptOwner]
end LeanVerify
