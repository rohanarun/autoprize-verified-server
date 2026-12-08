-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: jrobert1430-cyber (proof #99)

import Spec
open Autoprize

private structure SafeInv {n : Nat} (s : State n) : Prop where
  coordCommitVotes : s.coord = .committed → ∀ j : Fin n, s.votes j = some true
  shardCommitCoord : ∀ i : Fin n, s.shards i = .committed → s.coord = .committed
  voteNotWorking   : ∀ i : Fin n, s.votes i ≠ none → s.shards i ≠ .working
  shardAbortedImp  : ∀ i : Fin n, s.shards i = .aborted → s.coord = .aborted ∨ s.votes i = some false

private theorem inv_init (n : Nat) : SafeInv (initState n) where
  coordCommitVotes h := by cases h
  shardCommitCoord _ h := by cases h
  voteNotWorking _ h := by exact False.elim (h rfl)
  shardAbortedImp _ h := by cases h

private theorem inv_step {n : Nat} {s s' : State n} (hI : SafeInv s) (hS : Step n s s') : SafeInv s' := by
  cases hS with
  | votePrepare i hWork =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro hC j
        by_cases hji : j = i
        · simp [hji]
        · simp [hji, hI.coordCommitVotes hC j]
      · intro j hSh
        by_cases hji : j = i
        · simp [hji] at hSh
        · simp [hji] at hSh
          exact hI.shardCommitCoord j hSh
      · intro j hV
        by_cases hji : j = i
        · simp [hji]
        · simp [hji] at hV ⊢
          exact hI.voteNotWorking j hV
      · intro j hAb
        by_cases hji : j = i
        · simp [hji] at hAb
        · simp [hji] at hAb ⊢
          exact hI.shardAbortedImp j hAb
  | voteAbort i hWork =>
      have hViNone : s.votes i = none := by
        cases hv : s.votes i with
        | none => rfl
        | some b =>
            have hnw := hI.voteNotWorking i (by simp [hv])
            exact False.elim (hnw hWork)
      have hCoordNeC : s.coord ≠ .committed := by
        intro hC
        have hT := hI.coordCommitVotes hC i
        rw [hViNone] at hT
        cases hT
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro hC
        exact False.elim (hCoordNeC hC)
      · intro j hSh
        by_cases hji : j = i
        · simp [hji] at hSh
        · simp [hji] at hSh
          exact hI.shardCommitCoord j hSh
      · intro j hV
        by_cases hji : j = i
        · simp [hji]
        · simp [hji] at hV ⊢
          exact hI.voteNotWorking j hV
      · intro j hAb
        by_cases hji : j = i
        · right; simp [hji]
        · simp [hji] at hAb ⊢
          exact hI.shardAbortedImp j hAb
  | coordCommit hInit hAllPrep =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro _ j; exact hAllPrep j
      · intro _ _; rfl
      · exact hI.voteNotWorking
      · intro j hAb
        cases hI.shardAbortedImp j hAb with
        | inl hCA => rw [hInit] at hCA; cases hCA
        | inr hVF => rw [hAllPrep j] at hVF; cases hVF
  | coordAbort hInit =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro hC; cases hC
      · intro j hSh
        have hC := hI.shardCommitCoord j hSh
        rw [hInit] at hC
        cases hC
      · exact hI.voteNotWorking
      · intro _ _; left; rfl
  | shardCommit i hCoord _ =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · exact hI.coordCommitVotes
      · intro _ _; exact hCoord
      · intro j hV
        by_cases hji : j = i
        · simp [hji]
        · simp [hji]
          exact hI.voteNotWorking j hV
      · intro j hAb
        by_cases hji : j = i
        · simp [hji] at hAb
        · simp [hji] at hAb
          exact hI.shardAbortedImp j hAb
  | shardAbort i hCoord _ =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · exact hI.coordCommitVotes
      · intro j hSh
        by_cases hji : j = i
        · simp [hji] at hSh
        · simp [hji] at hSh
          exact hI.shardCommitCoord j hSh
      · intro j hV
        by_cases hji : j = i
        · simp [hji]
        · simp [hji]
          exact hI.voteNotWorking j hV
      · intro _ _; left; exact hCoord

private theorem inv_reachable {n : Nat} {s : State n} (hR : Reachable n s) : SafeInv s := by
  induction hR with
  | init => exact inv_init n
  | step _ hS ih => exact inv_step ih hS

theorem solution : Statement := by
  intro n s hR
  have hI := inv_reachable hR
  refine ⟨?_, ?_, ?_⟩
  · intro i j ⟨hCi, hAj⟩
    have hCoordC := hI.shardCommitCoord i hCi
    have hVjT := hI.coordCommitVotes hCoordC j
    cases hI.shardAbortedImp j hAj with
    | inl hCoordA => rw [hCoordC] at hCoordA; cases hCoordA
    | inr hVjF => rw [hVjT] at hVjF; cases hVjF
  · intro i hCi j
    exact hI.coordCommitVotes (hI.shardCommitCoord i hCi) j
  · intro i hViF j hCj
    have hViT := hI.coordCommitVotes (hI.shardCommitCoord j hCj) i
    rw [hViF] at hViT
    cases hViT