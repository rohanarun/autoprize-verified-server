namespace Autoprize

structure State where
  store    : Nat -> Option Nat     -- idempotencyKey -> storedResult
  executed : List (Nat × Nat)      -- (key, result) side-effects executed

def initState : State :=
  { store := fun _ => none, executed := [] }

inductive Step : State -> State -> Prop where
  | execFresh (s : State) (key res : Nat)
      (hFresh : s.store key = none) :
      Step s
        { store    := fun k => if k = key then some res else s.store k
          executed := (key, res) :: s.executed }
  | replayCached (s : State) (key res : Nat)
      (hCached : s.store key = some res) :
      Step s s

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def uniqueExecKeys : List (Nat × Nat) -> Prop
  | [] => True
  | (k, _) :: rest => (∀ r, (k, r) ∉ rest) ∧ uniqueExecKeys rest

def Statement : Prop :=
  ∀ s, Reachable s ->
    uniqueExecKeys s.executed ∧
    ∀ k r, (k, r) ∈ s.executed -> s.store k = some r

end Autoprize
