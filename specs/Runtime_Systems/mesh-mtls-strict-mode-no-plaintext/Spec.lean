namespace Autoprize

inductive PeerAuthMode where
  | permissive
  | strict
  deriving DecidableEq, Repr

structure ConnLog where
  mode : PeerAuthMode
  tlsAccepted : Nat
  plaintextAccepted : Nat
  deriving DecidableEq, Repr

inductive StrictStep : ConnLog → ConnLog → Prop where
  | acceptTls (s : ConnLog) :
      StrictStep s { s with tlsAccepted := s.tlsAccepted + 1 }
  | acceptPlaintext (s : ConnLog) (hMode : s.mode = .permissive) :
      StrictStep s { s with plaintextAccepted := s.plaintextAccepted + 1 }

inductive StrictReach : ConnLog → ConnLog → Prop where
  | refl (s : ConnLog) : StrictReach s s
  | step {s1 s2 s3 : ConnLog} : StrictStep s1 s2 → StrictReach s2 s3 → StrictReach s1 s3

def Statement : Prop :=
  ∀ s : ConnLog,
    StrictReach { mode := .strict, tlsAccepted := 0, plaintextAccepted := 0 } s →
    s.mode = .strict ∧ s.plaintextAccepted = 0

end Autoprize