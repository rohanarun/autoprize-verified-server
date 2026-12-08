namespace Autoprize

structure ConcState where
  limit  : Nat
  active : List Nat
  deriving DecidableEq

inductive Step : ConcState -> ConcState -> Prop where
  | openStream (s : ConcState) (sid : Nat) :
      sid ∉ s.active ->
      s.active.length < s.limit ->
      Step s { s with active := sid :: s.active }
  | closeStream (s : ConcState) (sid : Nat) :
      sid ∈ s.active ->
      Step s { s with active := s.active.erase sid }
  | raiseLimit (s : ConcState) (newLim : Nat) :
      newLim ≥ s.limit ->
      Step s { s with limit := newLim }

inductive Reachable (initLim : Nat) : ConcState -> Prop where
  | base : Reachable initLim { limit := initLim, active := [] }
  | step {s s' : ConcState} : Reachable initLim s -> Step s s' -> Reachable initLim s'

def Statement : Prop :=
  ∀ initLim s, Reachable initLim s ->
    s.active.length ≤ s.limit ∧
    s.active.Nodup ∧
    initLim ≤ s.limit

end Autoprize
