-- Grounded in quantum-certificates (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def quantum_certificatesUnitCostWei : Nat := 100000
def quantum_certificatesMaxCap : Nat := 10000
def quantum_certificatesDecimals : Nat := 18
inductive QuantumCertificatesErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
