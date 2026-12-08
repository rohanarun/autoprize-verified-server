namespace Autoprize

inductive LedgerOp where
  | topup (n : Nat)
  | debit (c : Nat)

structure LiveLedger where
  balance : Nat
  wal     : List LedgerOp

def stepLive (s : LiveLedger) : LedgerOp -> LiveLedger
  | .topup n =>
      { balance := s.balance + n, wal := s.wal ++ [.topup n] }
  | .debit c =>
      if c ≤ s.balance then
        { balance := s.balance - c, wal := s.wal ++ [.debit c] }
      else
        s

def applyWalOp (bal : Nat) : LedgerOp -> Nat
  | .topup n => bal + n
  | .debit c => bal - c

def replayWal (initBal : Nat) (wal : List LedgerOp) : Nat :=
  wal.foldl applyWalOp initBal

def runLive (initBal : Nat) (ops : List LedgerOp) : LiveLedger :=
  ops.foldl stepLive { balance := initBal, wal := [] }

def Statement : Prop :=
  ∀ (initBal : Nat) (ops : List LedgerOp),
    let sf := runLive initBal ops
    replayWal initBal sf.wal = sf.balance

end Autoprize
