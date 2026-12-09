-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1086)

import Spec

namespace Autoprize

theorem fold_snoc (initBal : Nat) (wal : List LedgerOp) (op : LedgerOp) :
    replayWal initBal (wal ++ [op]) = applyWalOp (replayWal initBal wal) op := by
  induction wal generalizing initBal with
  | nil => rfl
  | cons x xs ih =>
      dsimp only [replayWal] at *
      simp only [List.foldl_cons]
      exact ih (applyWalOp initBal x)

theorem step_pres (initBal : Nat) (s : LiveLedger) (op : LedgerOp)
    (h : replayWal initBal s.wal = s.balance) :
    replayWal initBal (stepLive s op).wal = (stepLive s op).balance := by
  cases op with
  | topup n =>
      simp only [stepLive, fold_snoc, h, applyWalOp]
  | debit c =>
      simp only [stepLive]
      split
      · simp only [fold_snoc, h, applyWalOp]
      · exact h

theorem fold_pres (initBal : Nat) (ops : List LedgerOp) (s : LiveLedger)
    (h : replayWal initBal s.wal = s.balance) :
    replayWal initBal (ops.foldl stepLive s).wal = (ops.foldl stepLive s).balance := by
  induction ops generalizing s with
  | nil => exact h
  | cons op rest ih => exact ih (stepLive s op) (step_pres initBal s op h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro initBal ops
  dsimp only [Autoprize.runLive]
  exact Autoprize.fold_pres initBal ops { balance := initBal, wal := [] } (by rfl)
