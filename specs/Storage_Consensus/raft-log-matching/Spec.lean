namespace Autoprize

structure Entry where
  term : Nat
  cmd : Nat
  deriving DecidableEq

structure State where
  log : Nat -> List Entry
  leader : Nat -> Option Nat
  currentTerm : Nat -> Nat

def initState : State :=
  { log := fun _ => []
    leader := fun _ => none
    currentTerm := fun _ => 0 }

inductive Step : State -> State -> Prop where
  | elect (s : State) (t n : Nat)
      (hNoLeader : s.leader t = none)
      (hTerm : s.currentTerm n < t) :
      Step s
        { log := s.log
          leader := fun t' => if t' = t then some n else s.leader t'
          currentTerm := fun n' => if n' = n then t else s.currentTerm n' }
  | leaderAppend (s : State) (t n cmd : Nat)
      (hLeader : s.leader t = some n)
      (hCur : s.currentTerm n = t) :
      Step s
        { log := fun n' => if n' = n then s.log n ++ [{ term := t, cmd := cmd }] else s.log n'
          leader := s.leader
          currentTerm := s.currentTerm }
  | replicate (s : State) (src dst prevLen : Nat) (e : Entry)
      (hNotLeader : s.leader (s.currentTerm dst) ≠ some dst)
      (hSrc : (s.log src)[prevLen]? = some e)
      (hPrev : prevLen = 0 ∨ (s.log dst)[prevLen - 1]? = (s.log src)[prevLen - 1]?) :
      Step s
        { log := fun n' => if n' = dst then (s.log dst).take prevLen ++ [e] else s.log n'
          leader := s.leader
          currentTerm := fun n' => if n' = dst then max (s.currentTerm dst) e.term else s.currentTerm n' }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

/-- Raft Log Matching Property: matching (index, term) implies identical prefixes up through index. -/
def Statement : Prop :=
  ∀ (s : State), Reachable s ->
    ∀ (n1 n2 i : Nat) (e1 e2 : Entry),
      (s.log n1)[i]? = some e1 ->
      (s.log n2)[i]? = some e2 ->
      e1.term = e2.term ->
      ∀ (j : Nat), j ≤ i -> (s.log n1)[j]? = (s.log n2)[j]?

end Autoprize
