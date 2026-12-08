namespace Autoprize

structure Flow where
  srcIp   : Nat
  srcPort : Nat
  deriving DecidableEq

structure State where
  nat : Nat -> Option Flow   -- extPort -> internal flow

def initState : State :=
  { nat := fun _ => none }

inductive Step : State -> State -> Prop where
  | allocPort (s : State) (extPort : Nat) (f : Flow)
      (hRange : 1024 ≤ extPort ∧ extPort ≤ 65535)
      (hFree : s.nat extPort = none)
      (hUniqueFlow : ∀ p, s.nat p ≠ some f) :
      Step s { nat := fun p => if p = extPort then some f else s.nat p }
  | releasePort (s : State) (extPort : Nat) :
      Step s { nat := fun p => if p = extPort then none else s.nat p }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ p f, s.nat p = some f -> 1024 ≤ p ∧ p ≤ 65535) ∧
    (∀ p1 p2 f, s.nat p1 = some f -> s.nat p2 = some f -> p1 = p2)

end Autoprize
