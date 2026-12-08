namespace Autoprize

structure LogEntry where
  lsn : Nat
  op : Nat

def StrictlyOrdered : List LogEntry → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a.lsn < b.lsn ∧ StrictlyOrdered (b :: rest)

def replayAfter (ckpt : Nat) (wal : List LogEntry) : List LogEntry :=
  wal.filter (fun e => decide (ckpt < e.lsn))

def Statement : Prop :=
  ∀ (ckpt : Nat) (wal : List LogEntry),
    StrictlyOrdered wal →
    StrictlyOrdered (replayAfter ckpt wal) ∧
    (∀ e, e ∈ replayAfter ckpt wal → ckpt < e.lsn)

end Autoprize