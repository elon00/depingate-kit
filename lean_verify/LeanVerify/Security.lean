import LeanVerify.Invariants
namespace LeanVerify
theorem depingate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : depingate_kitMint st amt val = none := by
  simp [depingate_kitMint, hLock]

theorem depingate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * depingate_kitUnitCostWei) : depingate_kitMint st amt val = none := by
  unfold depingate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem depingate_kit_zero_owner_rejected (st : ContractState) :
    depingate_kitAcceptOwner st 0 = none := by
  simp [depingate_kitAcceptOwner]
end LeanVerify
