namespace Autoprize

def isPrefix (a b : List Nat) : Prop :=
  ∃ suf, b = a ++ suf

structure State (n : Nat) where
  log : Fin n -> List Nat

def initState (n : Nat) : State n :=
  { log := fun _ => [] }

inductive Step (n : Nat) (hn : n ≥ 1) : State n -> State n -> Prop where
  | headWrite (s : State n) (v : Nat) :
      Step n hn s { log := fun i => if i = ⟨0, hn⟩ then s.log ⟨0, hn⟩ ++ [v] else s.log i }
  | forwardNext (s : State n) (k : Nat) (hk : k + 1 < n) (v : Nat)
      (hPrev : (s.log ⟨k, Nat.lt_of_succ_lt hk⟩)[(s.log ⟨k + 1, hk⟩).length]? = some v) :
      Step n hn s { log := fun i => if i = ⟨k + 1, hk⟩ then s.log ⟨k + 1, hk⟩ ++ [v] else s.log i }

inductive Reachable (n : Nat) (hn : n ≥ 1) : State n -> Prop where
  | init : Reachable n hn (initState n)
  | step {s s' : State n} : Reachable n hn s -> Step n hn s s' -> Reachable n hn s'

def Statement : Prop :=
  ∀ (n : Nat) (hn : n ≥ 1) (s : State n), Reachable n hn s ->
    ∀ (i j : Fin n), i.1 ≤ j.1 -> isPrefix (s.log j) (s.log i)

end Autoprize
