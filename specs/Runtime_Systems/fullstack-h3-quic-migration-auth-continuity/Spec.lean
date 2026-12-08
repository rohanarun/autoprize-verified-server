namespace Autoprize

inductive QuicMigOp where
  | startChallenge (newAddr token : Nat)
  | recvResponse (addr token : Nat)
  | dropChallenge

structure QuicMigState where
  principalId : Nat
  activeAddr  : Nat
  pending     : Option (Nat × Nat)
  validated   : List Nat

def stepQuicMig (s : QuicMigState) : QuicMigOp -> QuicMigState
  | .startChallenge newAddr tok =>
      { s with pending := some (newAddr, tok) }
  | .recvResponse addr tok =>
      match s.pending with
      | some (pAddr, pTok) =>
          if addr = pAddr && tok = pTok then
            { s with activeAddr := pAddr, pending := none, validated := pAddr :: s.validated }
          else s
      | none => s
  | .dropChallenge =>
      { s with pending := none }

def runQuicMig (pid initAddr : Nat) (ops : List QuicMigOp) : QuicMigState :=
  ops.foldl stepQuicMig
    { principalId := pid, activeAddr := initAddr, pending := none, validated := [initAddr] }

def Statement : Prop :=
  ∀ (pid initAddr : Nat) (ops : List QuicMigOp),
    let sf := runQuicMig pid initAddr ops
    sf.principalId = pid ∧ sf.activeAddr ∈ sf.validated

end Autoprize
