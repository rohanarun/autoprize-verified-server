namespace Autoprize

structure State where
  live : List Nat
  free : List Nat

def noDup : List Nat -> Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDup xs

def disjoint (a b : List Nat) : Prop :=
  ∀ x, x ∈ a -> x ∉ b

inductive Step : State -> State -> Prop where
  | alloc (s : State) (slot : Nat) (rest : List Nat)
      (hFree : s.free = slot :: rest) :
      Step s { live := slot :: s.live, free := rest }
  | release (s : State) (slot : Nat) (pre post : List Nat)
      (hLive : s.live = pre ++ slot :: post) :
      Step s { live := pre ++ post, free := slot :: s.free }

inductive Reachable (initFree : List Nat) : State -> Prop where
  | init : Reachable initFree { live := [], free := initFree }
  | step {s s' : State} : Reachable initFree s -> Step s s' -> Reachable initFree s'

def Statement : Prop :=
  ∀ (initFree : List Nat), noDup initFree ->
    ∀ s, Reachable initFree s ->
      noDup s.live ∧ noDup s.free ∧ disjoint s.live s.free ∧
      s.live.length + s.free.length = initFree.length

end Autoprize
