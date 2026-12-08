namespace Autoprize

structure KeyState where
  epoch   : Nat
  seq     : Nat
  history : List (Nat × Nat)
  deriving DecidableEq

def lexLt (a b : Nat × Nat) : Prop :=
  a.1 < b.1 ∨ (a.1 = b.1 ∧ a.2 < b.2)

inductive Step (maxSeq : Nat) : KeyState -> KeyState -> Prop where
  | sendRecord (s : KeyState) :
      s.seq < maxSeq ->
      Step maxSeq s { epoch := s.epoch, seq := s.seq + 1, history := (s.epoch, s.seq) :: s.history }
  | keyUpdate (s : KeyState) :
      Step maxSeq s { epoch := s.epoch + 1, seq := 0, history := s.history }

inductive Reachable (maxSeq : Nat) : KeyState -> Prop where
  | base : Reachable maxSeq { epoch := 0, seq := 0, history := [] }
  | step {s s' : KeyState} : Reachable maxSeq s -> Step maxSeq s s' -> Reachable maxSeq s'

def Statement : Prop :=
  ∀ maxSeq s, Reachable maxSeq s ->
    (∀ p ∈ s.history, lexLt p (s.epoch, s.seq)) ∧
    s.history.Nodup

end Autoprize
