namespace Autoprize

inductive FullServerOp where
  | handleReq (tlsOk rbacOk : Bool) (idemKey : Nat)
  | fsyncWal
  | startDrain

structure FullServerState where
  quotaCap   : Nat
  draining   : Bool
  quotaUsed  : Nat
  walKeys    : List Nat
  auditCount : Nat
  flushedLsn : Nat

def stepFullServer (s : FullServerState) : FullServerOp -> FullServerState
  | .handleReq tlsOk rbacOk k =>
      if !s.draining && tlsOk && rbacOk && s.quotaUsed < s.quotaCap && !(s.walKeys.contains k) then
        { s with
            quotaUsed := s.quotaUsed + 1
            walKeys := k :: s.walKeys
            auditCount := s.auditCount + 1 }
      else s
  | .fsyncWal =>
      { s with flushedLsn := s.walKeys.length }
  | .startDrain =>
      { s with draining := true }

def runFullServer (quotaCap : Nat) (ops : List FullServerOp) : FullServerState :=
  ops.foldl stepFullServer
    { quotaCap := quotaCap, draining := false, quotaUsed := 0
      walKeys := [], auditCount := 0, flushedLsn := 0 }

def Statement : Prop :=
  ∀ (quotaCap : Nat) (ops : List FullServerOp),
    let sf := runFullServer quotaCap ops
    sf.quotaUsed ≤ quotaCap ∧
    sf.walKeys.length = sf.quotaUsed ∧
    sf.auditCount = sf.walKeys.length ∧
    sf.flushedLsn ≤ sf.walKeys.length

end Autoprize
