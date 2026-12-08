namespace Autoprize

def sorted : List Nat -> Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => a < b ∧ sorted (b :: rest)

def childIndex (k : Nat) : List Nat -> Nat
  | [] => 0
  | sep :: rest => if k < sep then 0 else 1 + childIndex k rest

def Statement : Prop :=
  ∀ (k : Nat) (seps : List Nat),
    sorted seps ->
    let idx := childIndex k seps
    idx ≤ seps.length ∧
    (∀ i s, i < idx -> seps[i]? = some s -> s ≤ k) ∧
    (∀ s, seps[idx]? = some s -> k < s)

end Autoprize
