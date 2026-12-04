-- Grounded in bondx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bondxUnitCostWei : Nat := 1
def bondxMaxCap : Nat := 10000
def bondxDecimals : Nat := 9
inductive BondxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
