import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_certificates_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_certificatesMint st amt val = none := by
  simp [quantum_certificatesMint, hLock]

theorem quantum_certificates_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_certificatesUnitCostWei) : quantum_certificatesMint st amt val = none := by
  unfold quantum_certificatesMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_certificates_zero_owner_rejected (st : ContractState) :
    quantum_certificatesAcceptOwner st 0 = none := by
  simp [quantum_certificatesAcceptOwner]
end LeanVerify
