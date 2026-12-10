namespace Autoprize

def PK2VmmFsVmmGuardPage8FlushN : Nat → Nat → Nat
  | 0, d => d
  | k + 1, d => PK2VmmFsVmmGuardPage8FlushN k (d - 1)

def Statement : Prop :=
  ∀ n : Nat, PK2VmmFsVmmGuardPage8FlushN n n = 0

end Autoprize
