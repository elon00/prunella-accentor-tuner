import LeanVerify.Correctness
namespace LeanVerify
def prunella_accentor_tunerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (prunella_accentor_tunerMint prunella_accentor_tunerInit 2 (2 * prunella_accentor_tunerUnitCostWei)).isSome = true := by decide
example : prunella_accentor_tunerMint { prunella_accentor_tunerInit with locked := 2 } 1 prunella_accentor_tunerUnitCostWei = none := by decide
example : prunella_accentor_tunerAcceptOwner prunella_accentor_tunerInit 0 = none := by decide
end LeanVerify
