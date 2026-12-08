namespace Autoprize

structure State where
  usage : Nat

inductive Step (memLimit : Nat) : State -> State -> Prop where
  | alloc (s : State) (bytes : Nat)
      (hFit : s.usage + bytes ≤ memLimit) :
      Step memLimit s { usage := s.usage + bytes }
  | free (s : State) (bytes : Nat)
      (hLe : bytes ≤ s.usage) :
      Step memLimit s { usage := s.usage - bytes }

inductive Reachable (memLimit : Nat) : State -> Prop where
  | init : Reachable memLimit { usage := 0 }
  | step {s s' : State} : Reachable memLimit s -> Step memLimit s s' -> Reachable memLimit s'

def Statement : Prop :=
  ∀ (memLimit : Nat) (s : State), Reachable memLimit s -> s.usage ≤ memLimit

end Autoprize
