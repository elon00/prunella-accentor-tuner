-- Grounded in prunella-accentor-tuner (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prunella_accentor_tunerUnitCostWei : Nat := 100000
def prunella_accentor_tunerMaxCap : Nat := 10000
def prunella_accentor_tunerDecimals : Nat := 18
inductive PrunellaAccentorTunerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
