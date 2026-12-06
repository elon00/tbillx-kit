-- Grounded in tbillx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tbillx_kitUnitCostWei : Nat := 100000
def tbillx_kitMaxCap : Nat := 10000
def tbillx_kitDecimals : Nat := 18
inductive TbillxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
