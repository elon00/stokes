-- Grounded in stokes (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stokesUnitCostWei : Nat := 1
def stokesMaxCap : Nat := 10000
def stokesDecimals : Nat := 9
inductive StokesErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
