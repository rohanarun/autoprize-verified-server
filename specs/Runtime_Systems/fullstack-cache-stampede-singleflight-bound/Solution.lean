-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1038)

import Spec

namespace Autoprize

theorem arrive_inflight (s : SingleflightState) (h : s.inFlight = true) :
    (arriveMiss s).inFlight = true ∧ (arriveMiss s).dbQueries = s.dbQueries ∧
    (arriveMiss s).waiters = s.waiters + 1 := by
  have hstep : arriveMiss s = { s with waiters := s.waiters + 1 } := by simp [arriveMiss, h]
  rw [hstep]
  exact ⟨h, rfl, rfl⟩

theorem burst_inflight : ∀ (n : Nat) (s : SingleflightState), s.inFlight = true →
    (burstMisses n s).inFlight = true ∧ (burstMisses n s).dbQueries = s.dbQueries ∧
    (burstMisses n s).waiters = s.waiters + n
  | 0, s, h => ⟨h, rfl, by simp [burstMisses]⟩
  | n + 1, s, h => by
      have hdef : burstMisses (n + 1) s = burstMisses n (arriveMiss s) := rfl
      rw [hdef]
      have ha := arrive_inflight s h
      have ih := burst_inflight n (arriveMiss s) ha.1
      exact ⟨ih.1, ih.2.1.trans ha.2.1, by rw [ih.2.2, ha.2.2]; omega⟩

end Autoprize

theorem solution : Autoprize.Statement := by
  intro n
  cases n with
  | zero => simp [Autoprize.burstMisses]
  | succ k =>
      have hb := Autoprize.burst_inflight k
        (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 }) (by decide)
      have hdb : (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 }).dbQueries = 1 := by decide
      have hw : (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 }).waiters = 1 := by decide
      have hq : (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).dbQueries ≤ 1 := by
        rw [hb.2.1, hdb]
        exact Nat.le_refl 1
      have hwt : (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).waiters = k + 1 := by
        rw [hb.2.2, hw]
        omega
      have hdq : (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).dbQueries = 1 := by
        rw [hb.2.1]
        exact hdb
      show (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).dbQueries ≤ 1 ∧
        (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).waiters = k + 1 ∧
        (0 < k + 1 → (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).dbQueries = 1 ∧
          (Autoprize.burstMisses k (Autoprize.arriveMiss { inFlight := false, dbQueries := 0, waiters := 0 })).inFlight = true)
      exact ⟨hq, hwt, fun _ => ⟨hdq, hb.1⟩⟩
