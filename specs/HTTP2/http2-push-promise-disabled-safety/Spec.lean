namespace Autoprize

structure PushState where
  pushEnabled : Bool
  promised    : List Nat
  deriving DecidableEq

inductive Step : PushState -> PushState -> Prop where
  | disablePush (s : PushState) :
      Step s { s with pushEnabled := false }
  | sendPush (s : PushState) (sid : Nat) :
      s.pushEnabled = true -> sid % 2 = 0 -> sid > 0 -> sid ∉ s.promised ->
      Step s { s with promised := sid :: s.promised }

inductive Reachable (initEnabled : Bool) : PushState -> Prop where
  | base : Reachable initEnabled { pushEnabled := initEnabled, promised := [] }
  | step {s s' : PushState} : Reachable initEnabled s -> Step s s' -> Reachable initEnabled s'

def Statement : Prop :=
  (∀ s, Reachable false s -> s.pushEnabled = false ∧ s.promised = []) ∧
  (∀ init s, Reachable init s ->
    s.promised.Nodup ∧ ∀ sid ∈ s.promised, sid % 2 = 0 ∧ sid > 0)

end Autoprize
