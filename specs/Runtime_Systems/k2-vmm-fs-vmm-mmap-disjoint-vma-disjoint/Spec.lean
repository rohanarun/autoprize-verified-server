namespace Autoprize

def PK2VmmFsVmmMmapDisjoint2InVma (s e addr : Nat) : Prop := s ≤ addr ∧ addr < e

def Statement : Prop :=
  ∀ s1 e1 s2 e2 addr : Nat, e1 ≤ s2 →
    PK2VmmFsVmmMmapDisjoint2InVma s1 e1 addr → ¬ PK2VmmFsVmmMmapDisjoint2InVma s2 e2 addr

end Autoprize
