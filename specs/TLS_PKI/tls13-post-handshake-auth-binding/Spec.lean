namespace Autoprize

structure PhaState where
  nextCtx  : Nat
  pending  : List Nat
  accepted : List Nat
  deriving DecidableEq

inductive Step : PhaState -> PhaState -> Prop where
  | sendCertReq (s : PhaState) :
      Step s {
        nextCtx := s.nextCtx + 1
        pending := s.nextCtx :: s.pending
        accepted := s.accepted }
  | recvCert (s : PhaState) (ctx : Nat) :
      ctx ∈ s.pending ->
      Step s {
        nextCtx := s.nextCtx
        pending := s.pending.erase ctx
        accepted := ctx :: s.accepted }

inductive Reachable : PhaState -> Prop where
  | base : Reachable { nextCtx := 0, pending := [], accepted := [] }
  | step {s s' : PhaState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ c ∈ s.pending, c < s.nextCtx) ∧
    (∀ c ∈ s.accepted, c < s.nextCtx) ∧
    (∀ c, c ∈ s.pending -> c ∉ s.accepted) ∧
    s.pending.Nodup ∧
    s.accepted.Nodup

end Autoprize
