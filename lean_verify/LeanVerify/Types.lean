-- Grounded in prunex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prunex_runUnitCostWei : Nat := 100000
def prunex_runMaxCap : Nat := 10000
def prunex_runDecimals : Nat := 18
inductive PrunexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
