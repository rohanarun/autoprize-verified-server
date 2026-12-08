namespace Autoprize

inductive PnSpace where
  | initial | handshake | appData
  deriving DecidableEq

structure PnState where
  nextInit : Nat
  nextHs   : Nat
  nextApp  : Nat
  sent     : List (PnSpace × Nat)
  deriving DecidableEq

inductive Step : PnState -> PnState -> Prop where
  | sendInit (s : PnState) :
      Step s { s with nextInit := s.nextInit + 1, sent := (.initial, s.nextInit) :: s.sent }
  | sendHs (s : PnState) :
      Step s { s with nextHs := s.nextHs + 1, sent := (.handshake, s.nextHs) :: s.sent }
  | sendApp (s : PnState) :
      Step s { s with nextApp := s.nextApp + 1, sent := (.appData, s.nextApp) :: s.sent }

inductive Reachable : PnState -> Prop where
  | base : Reachable { nextInit := 0, nextHs := 0, nextApp := 0, sent := [] }
  | step {s s' : PnState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ pn, (.initial, pn) ∈ s.sent -> pn < s.nextInit) ∧
    (∀ pn, (.handshake, pn) ∈ s.sent -> pn < s.nextHs) ∧
    (∀ pn, (.appData, pn) ∈ s.sent -> pn < s.nextApp) ∧
    s.sent.Nodup

end Autoprize
