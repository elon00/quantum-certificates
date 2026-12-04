import LeanVerify.Correctness
namespace LeanVerify
def quantum_certificatesInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_certificatesMint quantum_certificatesInit 2 (2 * quantum_certificatesUnitCostWei)).isSome = true := by decide
example : quantum_certificatesMint { quantum_certificatesInit with locked := 2 } 1 quantum_certificatesUnitCostWei = none := by decide
example : quantum_certificatesAcceptOwner quantum_certificatesInit 0 = none := by decide
end LeanVerify
