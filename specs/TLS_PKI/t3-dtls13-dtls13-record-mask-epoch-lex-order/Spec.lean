namespace Autoprize

def PDtls13RecordMask7OrderKey (epoch seq : Nat) : Nat := epoch * (129) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 128 →
    PDtls13RecordMask7OrderKey e1 s1 < PDtls13RecordMask7OrderKey e2 s2

end Autoprize
