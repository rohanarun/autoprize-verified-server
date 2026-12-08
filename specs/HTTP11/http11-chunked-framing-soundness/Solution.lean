-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #312)

import Spec
open Autoprize

namespace AutoprizeSolution

theorem inv_step (s s' : ChunkState)
    (h1 : s.decodedLen + s.rem = s.chunkSizes.sum)
    (h2 : s.phase ≠ .readData → s.rem = 0)
    (hs : Step s s') :
    s'.decodedLen + s'.rem = s'.chunkSizes.sum ∧ (s'.phase ≠ .readData → s'.rem = 0) := by
  cases hs with
  | startChunk n hp hn =>
    have h0 : s.rem = 0 := h2 (by rw [hp]; decide)
    have e : (n :: s.chunkSizes).sum = n + s.chunkSizes.sum := by simp
    show s.decodedLen + n = (n :: s.chunkSizes).sum ∧ (ChunkPhase.readData ≠ ChunkPhase.readData → n = 0)
    refine ⟨?_, fun h => absurd rfl h⟩
    rw [e]
    omega
  | finishZero hp =>
    have h0 : s.rem = 0 := h2 (by rw [hp]; decide)
    show s.decodedLen + 0 = s.chunkSizes.sum ∧ (ChunkPhase.done ≠ ChunkPhase.readData → (0 : Nat) = 0)
    exact ⟨by omega, fun _ => rfl⟩
  | consumeBytes k hp hk hle =>
    show s.decodedLen + k + (s.rem - k) = s.chunkSizes.sum ∧
      ((if k = s.rem then ChunkPhase.readSize else ChunkPhase.readData) ≠ ChunkPhase.readData → s.rem - k = 0)
    refine ⟨by omega, ?_⟩
    intro h
    by_cases hk' : k = s.rem
    · omega
    · rw [if_neg hk'] at h
      exact absurd rfl h

theorem inv (s : ChunkState) (h : Reachable s) :
    s.decodedLen + s.rem = s.chunkSizes.sum ∧ (s.phase ≠ .readData → s.rem = 0) := by
  induction h with
  | base => exact ⟨rfl, fun _ => rfl⟩
  | step _ hs ih => exact inv_step _ _ ih.1 ih.2 hs

theorem no_step_done (s s' : ChunkState) (hd : s.phase = .done) : ¬ Step s s' := by
  intro hs
  cases hs with
  | startChunk _ hp _ => rw [hd] at hp; cases hp
  | finishZero hp => rw [hd] at hp; cases hp
  | consumeBytes _ hp _ _ => rw [hd] at hp; cases hp

end AutoprizeSolution

open AutoprizeSolution in
theorem solution : Statement := by
  unfold Statement
  intro s hr
  have ⟨h1, h2⟩ := inv s hr
  refine ⟨h1, fun hd => ?_, fun hd s' => no_step_done s s' hd⟩
  have h0 : s.rem = 0 := h2 (by rw [hd]; decide)
  exact ⟨h0, by omega⟩
