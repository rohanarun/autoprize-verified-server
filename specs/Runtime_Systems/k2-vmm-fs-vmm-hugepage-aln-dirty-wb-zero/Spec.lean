namespace Autoprize

def PK2VmmFsVmmHugepageAln8FlushN : Nat → Nat → Nat
  | 0, d => d
  | k + 1, d => PK2VmmFsVmmHugepageAln8FlushN k (d - 1)

def Statement : Prop :=
  ∀ n : Nat, PK2VmmFsVmmHugepageAln8FlushN n n = 0

end Autoprize
