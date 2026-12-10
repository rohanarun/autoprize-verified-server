namespace Autoprize

def PK2VmmFsFsPagecacheWb8FlushN : Nat → Nat → Nat
  | 0, d => d
  | k + 1, d => PK2VmmFsFsPagecacheWb8FlushN k (d - 1)

def Statement : Prop :=
  ∀ n : Nat, PK2VmmFsFsPagecacheWb8FlushN n n = 0

end Autoprize
