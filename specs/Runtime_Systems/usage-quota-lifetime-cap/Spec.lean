namespace Autoprize

structure State where
  used    : Nat -> Nat
  granted : List Nat    -- userIds whose requests were granted

def initState : State :=
  { used := fun _ => 0, granted := [] }

inductive Step (maxQuota : Nat) : State -> State -> Prop where
  | grant (s : State) (uid : Nat)
      (hUnder : s.used uid < maxQuota) :
      Step maxQuota s
        { used    := fun u => if u = uid then s.used uid + 1 else s.used u
          granted := uid :: s.granted }

inductive Reachable (maxQuota : Nat) : State -> Prop where
  | init : Reachable maxQuota initState
  | step {s s' : State} : Reachable maxQuota s -> Step maxQuota s s' -> Reachable maxQuota s'

def Statement : Prop :=
  ∀ (maxQuota : Nat) (s : State), Reachable maxQuota s ->
    ∀ uid, s.used uid ≤ maxQuota ∧ (s.granted.filter (fun u => u == uid)).length = s.used uid

end Autoprize
