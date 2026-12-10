namespace Autoprize

def PK2VmmFsVmmMmapDisjoint8FlushN : Nat → Nat → Nat
  | 0, d => d
  | k + 1, d => PK2VmmFsVmmMmapDisjoint8FlushN k (d - 1)

def Statement : Prop :=
  ∀ n : Nat, PK2VmmFsVmmMmapDisjoint8FlushN n n = 0

end Autoprize
