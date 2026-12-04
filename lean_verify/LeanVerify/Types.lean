-- Grounded in muon (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def muonUnitCostWei : Nat := 1
def muonMaxCap : Nat := 10000
def muonDecimals : Nat := 9
inductive MuonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
