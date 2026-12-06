import LeanVerify.Invariants
namespace LeanVerify
theorem tbillx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tbillx_kitMint st amt val = none := by
  simp [tbillx_kitMint, hLock]

theorem tbillx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tbillx_kitUnitCostWei) : tbillx_kitMint st amt val = none := by
  unfold tbillx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem tbillx_kit_zero_owner_rejected (st : ContractState) :
    tbillx_kitAcceptOwner st 0 = none := by
  simp [tbillx_kitAcceptOwner]
end LeanVerify
