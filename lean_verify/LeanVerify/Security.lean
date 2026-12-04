import LeanVerify.Invariants
namespace LeanVerify
theorem echox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : echoxMint st amt val = none := by
  simp [echoxMint, hLock]

theorem echox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * echoxUnitCostWei) : echoxMint st amt val = none := by
  unfold echoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem echox_zero_owner_rejected (st : ContractState) :
    echoxAcceptOwner st 0 = none := by
  simp [echoxAcceptOwner]
end LeanVerify
