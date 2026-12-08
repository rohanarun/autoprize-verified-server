namespace Autoprize

structure AbGroup (G : Type) where
  zero : G
  add : G → G → G
  add_zero : ∀ x, add x zero = x
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)

def smul {G : Type} (A : AbGroup G) : Nat → G → G
  | 0, _ => A.zero
  | n + 1, x => A.add x (smul A n x)

def Statement : Prop :=
  ∀ (G : Type) (A : AbGroup G) (sb r ka : G),
    sb = A.add r ka →
    smul A 8 sb = A.add (smul A 8 r) (smul A 8 ka)

end Autoprize