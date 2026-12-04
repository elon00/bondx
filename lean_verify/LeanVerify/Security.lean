import LeanVerify.Invariants
namespace LeanVerify
theorem bondx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bondxMint st amt val = none := by
  simp [bondxMint, hLock]

theorem bondx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bondxUnitCostWei) : bondxMint st amt val = none := by
  unfold bondxMint
  simp [Nat.not_le_of_lt hUnder]

theorem bondx_zero_owner_rejected (st : ContractState) :
    bondxAcceptOwner st 0 = none := by
  simp [bondxAcceptOwner]
end LeanVerify
