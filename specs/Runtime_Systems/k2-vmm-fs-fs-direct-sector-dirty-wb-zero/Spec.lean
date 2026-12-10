namespace Autoprize

def PK2VmmFsFsDirectSector8FlushN : Nat → Nat → Nat
  | 0, d => d
  | k + 1, d => PK2VmmFsFsDirectSector8FlushN k (d - 1)

def Statement : Prop :=
  ∀ n : Nat, PK2VmmFsFsDirectSector8FlushN n n = 0

end Autoprize
