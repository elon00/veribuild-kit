-- Grounded in veribuild-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veribuild_kitUnitCostWei : Nat := 100000
def veribuild_kitMaxCap : Nat := 10000
def veribuild_kitDecimals : Nat := 18
inductive VeribuildKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
