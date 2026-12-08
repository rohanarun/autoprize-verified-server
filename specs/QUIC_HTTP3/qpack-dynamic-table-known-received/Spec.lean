namespace Autoprize

structure QpackState where
  dropped       : Nat
  knownReceived : Nat
  inserted      : Nat
  refs          : List Nat -- absolute indices referenced while live
  deriving DecidableEq

inductive Step : QpackState -> QpackState -> Prop where
  | insertEntry (s : QpackState) :
      Step s { s with inserted := s.inserted + 1 }
  | ackUpTo (s : QpackState) (k : Nat) :
      s.knownReceived ≤ k -> k ≤ s.inserted ->
      Step s { s with knownReceived := k }
  | evictOldest (s : QpackState) :
      s.dropped < s.knownReceived ->
      Step s { s with dropped := s.dropped + 1 }
  | emitRef (s : QpackState) (idx : Nat) :
      s.dropped ≤ idx -> idx < s.inserted ->
      Step s { s with refs := idx :: s.refs }

inductive Reachable : QpackState -> Prop where
  | base : Reachable { dropped := 0, knownReceived := 0, inserted := 0, refs := [] }
  | step {s s' : QpackState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.dropped ≤ s.knownReceived ∧
    s.knownReceived ≤ s.inserted ∧
    (∀ idx ∈ s.refs, idx < s.inserted)

end Autoprize
