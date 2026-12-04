import LeanVerify.Invariants
namespace LeanVerify
theorem rigx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rigxMint st amt val = none := by
  simp [rigxMint, hLock]

theorem rigx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rigxUnitCostWei) : rigxMint st amt val = none := by
  unfold rigxMint
  simp [Nat.not_le_of_lt hUnder]

theorem rigx_zero_owner_rejected (st : ContractState) :
    rigxAcceptOwner st 0 = none := by
  simp [rigxAcceptOwner]
end LeanVerify
