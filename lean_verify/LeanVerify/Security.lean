import LeanVerify.Invariants
namespace LeanVerify
theorem chaumx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chaumx_gateMint st amt val = none := by
  simp [chaumx_gateMint, hLock]

theorem chaumx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chaumx_gateUnitCostWei) : chaumx_gateMint st amt val = none := by
  unfold chaumx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem chaumx_gate_zero_owner_rejected (st : ContractState) :
    chaumx_gateAcceptOwner st 0 = none := by
  simp [chaumx_gateAcceptOwner]
end LeanVerify
