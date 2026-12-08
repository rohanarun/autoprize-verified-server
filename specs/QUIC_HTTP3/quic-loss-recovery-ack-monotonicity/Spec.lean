namespace Autoprize

structure State where
  nextPn       : Nat
  largestAcked : Option Nat
  acked        : List Nat
  lost         : List Nat

def initState : State :=
  { nextPn := 0, largestAcked := none, acked := [], lost := [] }

def optMax (o : Option Nat) (x : Nat) : Nat :=
  match o with
  | none => x
  | some m => max m x

inductive Step : State -> State -> Prop where
  | sendPkt (s : State) :
      Step s { s with nextPn := s.nextPn + 1 }
  | recvAck (s : State) (pn : Nat)
      (hSent : pn < s.nextPn)
      (hNotLost : pn ∉ s.lost) :
      Step s
        { s with
          largestAcked := some (optMax s.largestAcked pn)
          acked := pn :: s.acked }
  | declareLost (s : State) (pn la : Nat)
      (hLA : s.largestAcked = some la)
      (hGap : pn + 3 ≤ la)
      (hNotAcked : pn ∉ s.acked) :
      Step s { s with lost := pn :: s.lost }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

/-- QUIC Loss Recovery Safety:
    (1) Every acked and lost packet was genuinely sent (< nextPn), and acked ∩ lost = ∅;
    (2) largestAcked is monotonically non-decreasing across all future transitions. -/
def Statement : Prop :=
  (∀ s, Reachable s ->
    (∀ pn ∈ s.acked, pn < s.nextPn) ∧
    (∀ pn ∈ s.lost, pn < s.nextPn) ∧
    (∀ pn, ¬ (pn ∈ s.acked ∧ pn ∈ s.lost)) ∧
    (∀ la, s.largestAcked = some la -> la < s.nextPn)) ∧
  (∀ s s' la, Reachable s -> MultiStep s s' ->
    s.largestAcked = some la ->
    ∃ la', s'.largestAcked = some la' ∧ la ≤ la')

end Autoprize
