import LeanVerify.Invariants
namespace LeanVerify
theorem maskx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : maskxMint st amt val = none := by
  simp [maskxMint, hLock]

theorem maskx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * maskxUnitCostWei) : maskxMint st amt val = none := by
  unfold maskxMint
  simp [Nat.not_le_of_lt hUnder]

theorem maskx_zero_owner_rejected (st : ContractState) :
    maskxAcceptOwner st 0 = none := by
  simp [maskxAcceptOwner]
end LeanVerify
