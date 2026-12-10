namespace Autoprize

def PK2VmmFsFsFlockExcl8FlushN : Nat → Nat → Nat
  | 0, d => d
  | k + 1, d => PK2VmmFsFsFlockExcl8FlushN k (d - 1)

def Statement : Prop :=
  ∀ n : Nat, PK2VmmFsFsFlockExcl8FlushN n n = 0

end Autoprize
