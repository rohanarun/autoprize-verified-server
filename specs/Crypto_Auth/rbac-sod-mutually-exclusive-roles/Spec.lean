namespace Autoprize

inductive SodOp where
  | assign (r : Nat)
  | revoke (r : Nat)

def noConflictWith (conflicts : Nat -> Nat -> Bool) (r : Nat) (roles : List Nat) : Bool :=
  roles.all (fun x => !conflicts r x && !conflicts x r)

def stepSod (conflicts : Nat -> Nat -> Bool) (roles : List Nat) : SodOp -> List Nat
  | .assign r =>
      if noConflictWith conflicts r roles then r :: roles else roles
  | .revoke r =>
      roles.filter (fun x => decide (x ≠ r))

def runSod (conflicts : Nat -> Nat -> Bool) (ops : List SodOp) : List Nat :=
  ops.foldl (stepSod conflicts) []

def sodValid (conflicts : Nat -> Nat -> Bool) (roles : List Nat) : Prop :=
  ∀ x y, x ∈ roles -> y ∈ roles -> x ≠ y -> conflicts x y = false

def Statement : Prop :=
  ∀ (conflicts : Nat -> Nat -> Bool) (ops : List SodOp),
    (∀ r, conflicts r r = false) ->
    sodValid conflicts (runSod conflicts ops)

end Autoprize
