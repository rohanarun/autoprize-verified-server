namespace Autoprize

structure QuicKeyState where
  gen   : Nat
  phase : Bool
  log   : List (Nat × Bool)
  deriving DecidableEq

inductive Step : QuicKeyState -> QuicKeyState -> Prop where
  | sendPkt (s : QuicKeyState) :
      Step s { s with log := (s.gen, s.phase) :: s.log }
  | keyUpdate (s : QuicKeyState) :
      Step s { gen := s.gen + 1, phase := !s.phase, log := s.log }

inductive Reachable : QuicKeyState -> Prop where
  | base : Reachable { gen := 0, phase := false, log := [] }
  | step {s s' : QuicKeyState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.phase = decide (s.gen % 2 = 1)) ∧
    (∀ p ∈ s.log, p.1 ≤ s.gen ∧ p.2 = decide (p.1 % 2 = 1))

end Autoprize
