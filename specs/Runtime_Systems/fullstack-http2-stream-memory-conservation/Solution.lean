-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #495)

import Spec

theorem solution : Autoprize.Statement := by
  intro maxConns maxStreams conns hlen hmem
  induction conns generalizing maxConns with
  | nil => simp [Autoprize.sumStreams]
  | cons c cs ih =>
    cases maxConns with
    | zero => simp at hlen
    | succ k =>
      simp only [List.length_cons] at hlen
      have hc : c ≤ maxStreams := hmem c (List.mem_cons_self ..)
      have hcs : Autoprize.sumStreams cs ≤ k * maxStreams :=
        ih k (by omega) (fun x hx => hmem x (List.mem_cons_of_mem c hx))
      simp only [Autoprize.sumStreams, Nat.succ_mul]
      omega
