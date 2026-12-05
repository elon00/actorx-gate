-- Grounded in actorx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def actorx_gateUnitCostWei : Nat := 100000
def actorx_gateMaxCap : Nat := 10000
def actorx_gateDecimals : Nat := 18
inductive ActorxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
