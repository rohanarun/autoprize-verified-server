namespace Autoprize

def countFin : (n : Nat) -> (Fin n -> Bool) -> Nat
  | 0, _ => 0
  | n + 1, p =>
      (if p ⟨n, Nat.lt_succ_self n⟩ then 1 else 0) +
      countFin n (fun i => p ⟨i.1, Nat.lt_succ_of_lt i.2⟩)

def IsQuorum (n : Nat) (q : Fin n -> Bool) : Prop :=
  2 * countFin n q > n

structure State (n : Nat) where
  maxBal : Fin n -> Nat
  votes  : Fin n -> List (Nat × Nat)
  sent2a : List (Nat × Nat)

def initState (n : Nat) : State n :=
  { maxBal := fun _ => 0
    votes  := fun _ => []
    sent2a := [] }

/-- Lamport's safe-value condition for proposing (b, v) given promised quorum q. -/
def SafeAt (n : Nat) (s : State n) (q : Fin n -> Bool) (b v : Nat) : Prop :=
  (∀ a b' v', q a = true -> (b', v') ∈ s.votes a -> b' ≥ b) ∨
  (∃ aMax bMax, q aMax = true ∧ bMax < b ∧ (bMax, v) ∈ s.votes aMax ∧
    ∀ a' b' v', q a' = true -> (b', v') ∈ s.votes a' -> b' < b -> b' ≤ bMax)

inductive Step (n : Nat) : State n -> State n -> Prop where
  | phase1b (s : State n) (a : Fin n) (b : Nat)
      (hGt : b > s.maxBal a) :
      Step n s
        { maxBal := fun a' => if a' = a then b else s.maxBal a'
          votes  := s.votes
          sent2a := s.sent2a }
  | phase2a (s : State n) (b v : Nat) (q : Fin n -> Bool)
      (hPos : b ≥ 1)
      (hUnique : ∀ v', (b, v') ∉ s.sent2a)
      (hQuorum : IsQuorum n q)
      (hPromised : ∀ a, q a = true -> s.maxBal a ≥ b)
      (hSafe : SafeAt n s q b v) :
      Step n s
        { maxBal := s.maxBal
          votes  := s.votes
          sent2a := (b, v) :: s.sent2a }
  | phase2b (s : State n) (a : Fin n) (b v : Nat)
      (hSent : (b, v) ∈ s.sent2a)
      (hLe : s.maxBal a ≤ b) :
      Step n s
        { maxBal := fun a' => if a' = a then b else s.maxBal a'
          votes  := fun a' => if a' = a then (b, v) :: s.votes a else s.votes a'
          sent2a := s.sent2a }

inductive Reachable (n : Nat) : State n -> Prop where
  | init : Reachable n (initState n)
  | step {s s' : State n} : Reachable n s -> Step n s s' -> Reachable n s'

def Chosen (n : Nat) (s : State n) (v : Nat) : Prop :=
  ∃ b q, IsQuorum n q ∧ ∀ a, q a = true -> (b, v) ∈ s.votes a

/-- Paxos Safety: no two distinct values can ever be chosen in any reachable state. -/
def Statement : Prop :=
  ∀ (n : Nat) (s : State n), Reachable n s ->
    ∀ (v1 v2 : Nat), Chosen n s v1 -> Chosen n s v2 -> v1 = v2

end Autoprize
