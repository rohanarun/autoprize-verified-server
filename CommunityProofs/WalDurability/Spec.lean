-- Auto-wired verbatim from specs/Runtime_Systems/fullstack-wal-fsync-ack-durability/Spec.lean (sha256:aed981efda68b853)
namespace Community.WalDurability

namespace Autoprize

inductive WalOp where
  | append (n : Nat)
  | fsync
  | ackHttp (lsn : Nat)
  | crashRecover

structure WalState where
  appendedLsn : Nat
  flushedLsn  : Nat
  ackedLsn    : Nat

def stepWal (s : WalState) : WalOp -> WalState
  | .append n => { s with appendedLsn := s.appendedLsn + n }
  | .fsync => { s with flushedLsn := s.appendedLsn }
  | .ackHttp lsn =>
      if lsn ≤ s.flushedLsn then { s with ackedLsn := Nat.max s.ackedLsn lsn } else s
  | .crashRecover =>
      { s with appendedLsn := s.flushedLsn }

def runWal (ops : List WalOp) : WalState :=
  ops.foldl stepWal { appendedLsn := 0, flushedLsn := 0, ackedLsn := 0 }

def Statement : Prop :=
  ∀ (ops : List WalOp),
    let sf := runWal ops
    sf.ackedLsn ≤ sf.flushedLsn ∧ sf.flushedLsn ≤ sf.appendedLsn

end Autoprize

end Community.WalDurability
