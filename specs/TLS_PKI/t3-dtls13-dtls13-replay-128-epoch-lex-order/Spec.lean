namespace Autoprize

def PDtls13Replay1287OrderKey (epoch seq : Nat) : Nat := epoch * (129) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 128 →
    PDtls13Replay1287OrderKey e1 s1 < PDtls13Replay1287OrderKey e2 s2

end Autoprize
