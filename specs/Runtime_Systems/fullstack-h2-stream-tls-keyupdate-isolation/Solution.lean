-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1069)

import Spec

namespace Autoprize

theorem fold_credit : ∀ (l : List H2TlsEvent) (s : H2TlsState),
    s.winRem + s.bytesSent = s.totalCredit →
    (l.foldl stepH2Tls s).winRem + (l.foldl stepH2Tls s).bytesSent
      = (l.foldl stepH2Tls s).totalCredit
  | [], s, h => h
  | e :: l, s, h => by
    simp only [List.foldl_cons]
    apply fold_credit l
    cases e with
    | sendData n =>
      by_cases hn : n ≤ s.winRem
      · simp only [stepH2Tls, if_pos hn]
        omega
      · simp only [stepH2Tls, if_neg hn]
        exact h
    | windowUpdate w =>
      simp only [stepH2Tls]
      omega
    | tlsKeyUpdate => exact h

theorem fold_key : ∀ (l : List H2TlsEvent) (s : H2TlsState),
    (l.foldl stepH2Tls s).keyEpoch = s.keyEpoch + countKeyUpdates l
  | [], s => by simp [countKeyUpdates]
  | e :: l, s => by
    simp only [List.foldl_cons]
    rw [fold_key l]
    cases e with
    | sendData n =>
      by_cases hn : n ≤ s.winRem
      · simp [stepH2Tls, countKeyUpdates, if_pos hn]
      · simp [stepH2Tls, countKeyUpdates, if_neg hn]
    | windowUpdate w => simp [stepH2Tls, countKeyUpdates]
    | tlsKeyUpdate =>
      simp only [stepH2Tls, countKeyUpdates]
      omega

end Autoprize

theorem solution : Autoprize.Statement := by
  intro initWin evs
  dsimp only
  constructor
  · exact Autoprize.fold_credit evs _ (Nat.add_zero initWin)
  · simp only [Autoprize.runH2Tls]
    rw [Autoprize.fold_key]
    exact Nat.zero_add _
