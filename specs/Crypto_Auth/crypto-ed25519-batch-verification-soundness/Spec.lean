namespace Autoprize

structure AbGroup (G : Type) where
  zero : G
  add : G → G → G
  add_zero : ∀ x, add x zero = x
  zero_add : ∀ x, add zero x = x
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)

def smul {G : Type} (A : AbGroup G) : Nat → G → G
  | 0, _ => A.zero
  | n + 1, x => A.add x (smul A n x)

structure SigItem (G : Type) where
  weight : Nat
  sPt : G
  rPt : G
  kPt : G

def sumS {G : Type} (A : AbGroup G) : List (SigItem G) → G
  | [] => A.zero
  | it :: rest => A.add (smul A it.weight it.sPt) (sumS A rest)

def sumR {G : Type} (A : AbGroup G) : List (SigItem G) → G
  | [] => A.zero
  | it :: rest => A.add (smul A it.weight it.rPt) (sumR A rest)

def sumK {G : Type} (A : AbGroup G) : List (SigItem G) → G
  | [] => A.zero
  | it :: rest => A.add (smul A it.weight it.kPt) (sumK A rest)

def Statement : Prop :=
  ∀ (G : Type) (A : AbGroup G) (items : List (SigItem G)),
    (∀ it ∈ items, it.sPt = A.add it.rPt it.kPt) →
    sumS A items = A.add (sumR A items) (sumK A items)

end Autoprize