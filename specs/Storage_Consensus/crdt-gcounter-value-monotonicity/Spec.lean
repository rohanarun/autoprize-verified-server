namespace Autoprize

def GCounter := Nat → Nat

def mergeGC (a b : GCounter) : GCounter :=
  fun r => Nat.max (a r) (b r)

def gcValue : Nat → GCounter → Nat
  | 0, _ => 0
  | n + 1, c => gcValue n c + c n

def Statement : Prop :=
  ∀ (n : Nat) (a b : GCounter),
    gcValue n a ≤ gcValue n (mergeGC a b) ∧
    gcValue n b ≤ gcValue n (mergeGC a b)

end Autoprize