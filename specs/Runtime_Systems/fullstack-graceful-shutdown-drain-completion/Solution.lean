-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1067)

import Spec

namespace Autoprize

def SdInv (s : ShutdownState) : Prop :=
  s.acceptedAfterDrain = 0 ∧
  (s.phase = ServerPhase.stopped → s.inFlight = 0 ∧ s.walFlushed = true)

theorem sd_step (s : ShutdownState) (op : ShutdownOp) (hi : SdInv s) :
    SdInv (stepShutdown s op) := by
  obtain ⟨ha, hs⟩ := hi
  cases op with
  | acceptReq =>
      simp only [stepShutdown]
      split
      · rename_i hph
        refine ⟨?_, ?_⟩
        · show s.acceptedAfterDrain = 0
          exact ha
        · rw [hph]
          intro hp
          exact absurd hp (by decide)
      · exact ⟨ha, hs⟩
  | finishReq =>
      simp only [stepShutdown]
      split
      · rename_i hpos
        refine ⟨?_, ?_⟩
        · show s.acceptedAfterDrain = 0
          exact ha
        · intro hp
          have hz : s.inFlight = 0 := (hs hp).1
          omega
      · exact ⟨ha, hs⟩
  | beginDrain =>
      simp only [stepShutdown]
      split
      · rename_i hph
        refine ⟨?_, ?_⟩
        · show s.acceptedAfterDrain = 0
          exact ha
        · intro hp
          have hne : ServerPhase.draining ≠ ServerPhase.stopped := by decide
          exact absurd hp hne
      · exact ⟨ha, hs⟩
  | flushWal =>
      simp only [stepShutdown]
      split
      · rename_i hz
        refine ⟨?_, ?_⟩
        · show s.acceptedAfterDrain = 0
          exact ha
        · intro _
          exact ⟨hz, rfl⟩
      · exact ⟨ha, hs⟩
  | finalizeStop =>
      simp only [stepShutdown]
      split
      · rename_i hc
        have hb := hc
        rw [Bool.and_eq_true] at hb
        obtain ⟨hb1, hwf⟩ := hb
        rw [Bool.and_eq_true] at hb1
        obtain ⟨hph, hif⟩ := hb1
        have hd : s.phase = ServerPhase.draining := by
          cases hpp : s.phase <;> simp_all
        refine ⟨?_, ?_⟩
        · show s.acceptedAfterDrain = 0
          exact ha
        · intro _
          exact ⟨of_decide_eq_true hif, of_decide_eq_true hwf⟩
      · exact ⟨ha, hs⟩

theorem sd_fold : ∀ (ops : List ShutdownOp) (s : ShutdownState),
    SdInv s → SdInv (ops.foldl stepShutdown s)
  | [], s, hi => by
      simp only [List.foldl_nil]
      exact hi
  | op :: ops, s, hi => by
      rw [List.foldl_cons]
      exact sd_fold ops (stepShutdown s op) (sd_step s op hi)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro ops
  dsimp only
  have h0 : Autoprize.SdInv
      { phase := Autoprize.ServerPhase.running, inFlight := 0, walFlushed := true,
        acceptedAfterDrain := 0 } := by
    refine ⟨rfl, ?_⟩
    intro hp
    exact absurd hp (by decide)
  have hres := Autoprize.sd_fold ops _ h0
  exact ⟨hres.2, hres.1⟩
