import LeanVerify.Invariants
namespace LeanVerify
theorem veribuild_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veribuild_kitMint st amt val = none := by
  simp [veribuild_kitMint, hLock]

theorem veribuild_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veribuild_kitUnitCostWei) : veribuild_kitMint st amt val = none := by
  unfold veribuild_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem veribuild_kit_zero_owner_rejected (st : ContractState) :
    veribuild_kitAcceptOwner st 0 = none := by
  simp [veribuild_kitAcceptOwner]
end LeanVerify
