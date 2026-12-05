-- Grounded in chaumx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chaumx_gateUnitCostWei : Nat := 100000
def chaumx_gateMaxCap : Nat := 10000
def chaumx_gateDecimals : Nat := 18
inductive ChaumxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
