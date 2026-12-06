import LeanVerify.Invariants
namespace LeanVerify
theorem yieldr_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldr_kitMint st amt val = none := by
  simp [yieldr_kitMint, hLock]

theorem yieldr_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldr_kitUnitCostWei) : yieldr_kitMint st amt val = none := by
  unfold yieldr_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldr_kit_zero_owner_rejected (st : ContractState) :
    yieldr_kitAcceptOwner st 0 = none := by
  simp [yieldr_kitAcceptOwner]
end LeanVerify
