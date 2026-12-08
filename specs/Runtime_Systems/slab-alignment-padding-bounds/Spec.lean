namespace Autoprize

def alignUp (off a : Nat) : Nat :=
  ((off + a - 1) / a) * a

def Statement : Prop :=
  ∀ (off a : Nat),
    a > 0 →
    alignUp off a % a = 0 ∧
    off ≤ alignUp off a ∧
    alignUp off a < off + a

end Autoprize