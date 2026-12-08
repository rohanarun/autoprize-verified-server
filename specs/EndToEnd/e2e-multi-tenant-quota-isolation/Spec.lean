namespace Autoprize

def updMap (f : Nat -> Nat) (k v : Nat) : Nat -> Nat :=
  fun x => if x = k then v else f x

inductive Step (quota : Nat -> Nat) : (Nat -> Nat) -> (Nat -> Nat) -> Prop where
  | admit (active : Nat -> Nat) (t : Nat) :
      active t < quota t ->
      Step quota active (updMap active t (active t + 1))
  | complete (active : Nat -> Nat) (t : Nat) :
      active t > 0 ->
      Step quota active (updMap active t (active t - 1))

inductive Reachable (quota : Nat -> Nat) : (Nat -> Nat) -> Prop where
  | base : Reachable quota (fun _ => 0)
  | step {a a' : Nat -> Nat} : Reachable quota a -> Step quota a a' -> Reachable quota a'

def Statement : Prop :=
  ∀ quota a, Reachable quota a ->
    (∀ t, a t ≤ quota t) ∧
    (∀ a' t1 t2, Step quota a a' -> t1 ≠ t2 ->
      a' t1 = a t1 ∨ a' t2 = a t2)

end Autoprize
