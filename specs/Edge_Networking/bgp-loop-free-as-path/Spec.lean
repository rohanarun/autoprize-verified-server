namespace Autoprize

def loopFree : List Nat -> Prop
  | [] => True
  | a :: rest => a ∉ rest ∧ loopFree rest

structure State where
  routes : List (List Nat)

def initState : State :=
  { routes := [] }

inductive Step : State -> State -> Prop where
  | originate (s : State) (asn : Nat) :
      Step s { routes := [asn] :: s.routes }
  | propagate (s : State) (path : List Nat) (asn : Nat)
      (hKnown : path ∈ s.routes)
      (hNoLoop : asn ∉ path) :
      Step s { routes := (asn :: path) :: s.routes }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s -> ∀ path ∈ s.routes, loopFree path ∧ path ≠ []

end Autoprize
