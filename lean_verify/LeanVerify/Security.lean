import LeanVerify.Invariants
namespace LeanVerify
theorem muon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : muonMint st amt val = none := by
  simp [muonMint, hLock]

theorem muon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * muonUnitCostWei) : muonMint st amt val = none := by
  unfold muonMint
  simp [Nat.not_le_of_lt hUnder]

theorem muon_zero_owner_rejected (st : ContractState) :
    muonAcceptOwner st 0 = none := by
  simp [muonAcceptOwner]
end LeanVerify
