namespace Autoprize

structure EarlyState where
  acceptedBytes : Nat
  records       : List Nat
  aborted       : Bool
  deriving DecidableEq

inductive Step (maxEarly : Nat) : EarlyState -> EarlyState -> Prop where
  | recvEarly (s : EarlyState) (len : Nat) :
      s.aborted = false ->
      Step maxEarly s (if s.acceptedBytes + len ≤ maxEarly
        then { acceptedBytes := s.acceptedBytes + len, records := len :: s.records, aborted := false }
        else { s with aborted := true })

inductive Reachable (maxEarly : Nat) : EarlyState -> Prop where
  | base : Reachable maxEarly { acceptedBytes := 0, records := [], aborted := false }
  | step {s s' : EarlyState} : Reachable maxEarly s -> Step maxEarly s s' -> Reachable maxEarly s'

def Statement : Prop :=
  ∀ maxEarly s, Reachable maxEarly s ->
    s.acceptedBytes = s.records.sum ∧
    s.acceptedBytes ≤ maxEarly

end Autoprize
