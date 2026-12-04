import LeanVerify.Invariants
namespace LeanVerify
theorem enclavex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enclavexMint st amt val = none := by
  simp [enclavexMint, hLock]

theorem enclavex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enclavexUnitCostWei) : enclavexMint st amt val = none := by
  unfold enclavexMint
  simp [Nat.not_le_of_lt hUnder]

theorem enclavex_zero_owner_rejected (st : ContractState) :
    enclavexAcceptOwner st 0 = none := by
  simp [enclavexAcceptOwner]
end LeanVerify
