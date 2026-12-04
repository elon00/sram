-- Grounded in sram (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sramUnitCostWei : Nat := 1
def sramMaxCap : Nat := 10000
def sramDecimals : Nat := 9
inductive SramErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
