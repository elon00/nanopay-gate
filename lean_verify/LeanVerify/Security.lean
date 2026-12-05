import LeanVerify.Invariants
namespace LeanVerify
theorem nanopay_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanopay_gateMint st amt val = none := by
  simp [nanopay_gateMint, hLock]

theorem nanopay_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanopay_gateUnitCostWei) : nanopay_gateMint st amt val = none := by
  unfold nanopay_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanopay_gate_zero_owner_rejected (st : ContractState) :
    nanopay_gateAcceptOwner st 0 = none := by
  simp [nanopay_gateAcceptOwner]
end LeanVerify
