-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #992)

import Spec

namespace Autoprize

theorem upd_init (W seq : Nat) (w : ReplayWin) : (updateWin W w seq).initialized = true := by
  unfold updateWin
  split <;> (try split) <;> simp

theorem upd_max (W seq : Nat) (w : ReplayWin) : seq ≤ (updateWin W w seq).maxSeq := by
  unfold updateWin
  split <;> (try split) <;> simp <;> omega

theorem upd_contains (W seq : Nat) (w : ReplayWin) :
    (updateWin W w seq).seen.contains seq = true := by
  unfold updateWin
  split <;> (try split) <;> simp

theorem canAccept_seen (W seq : Nat) (w : ReplayWin)
    (hi : w.initialized = true) (hm : seq ≤ w.maxSeq) (hc : w.seen.contains seq = true) :
    canAccept W w seq = false := by
  have hgt : ¬ (seq > w.maxSeq) := by omega
  have hb : (!w.initialized) = false := by rw [hi]; rfl
  simp only [canAccept]
  rw [hb]
  simp only [Bool.false_eq_true, if_false]
  rw [if_neg hgt]
  rw [hc]
  simp

theorem update_no_reaccept (W seq : Nat) (w : ReplayWin) :
    canAccept W (updateWin W w seq) seq = false :=
  canAccept_seen W seq (updateWin W w seq) (upd_init W seq w) (upd_max W seq w)
    (upd_contains W seq w)

theorem canAccept_false_old (W seq : Nat) (w : ReplayWin) (hW : 0 < W)
    (hinit : w.initialized = true) (hold : seq + W ≤ w.maxSeq) :
    canAccept W w seq = false := by
  have hgt : ¬ (seq > w.maxSeq) := by omega
  have hnot2 : ¬ (w.maxSeq < seq + W) := by omega
  have hb : (!w.initialized) = false := by rw [hinit]; rfl
  have hd : decide (w.maxSeq < seq + W) = false := by
    rw [decide_eq_false_iff_not]
    exact hnot2
  simp only [canAccept]
  rw [hb]
  simp only [Bool.false_eq_true, if_false]
  rw [if_neg hgt]
  rw [hd]
  simp

end Autoprize

theorem solution : Autoprize.Statement := by
  intro W seq w hW
  refine ⟨?_, ?_⟩
  · intro hc
    exact Autoprize.update_no_reaccept W seq w
  · intro hinit hold
    exact Autoprize.canAccept_false_old W seq w hW hinit hold
