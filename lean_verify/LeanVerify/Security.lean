import LeanVerify.Invariants
namespace LeanVerify
theorem actorx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : actorx_gateMint st amt val = none := by
  simp [actorx_gateMint, hLock]

theorem actorx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * actorx_gateUnitCostWei) : actorx_gateMint st amt val = none := by
  unfold actorx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem actorx_gate_zero_owner_rejected (st : ContractState) :
    actorx_gateAcceptOwner st 0 = none := by
  simp [actorx_gateAcceptOwner]
end LeanVerify
