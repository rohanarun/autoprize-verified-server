namespace Autoprize

def PDtls13Replay2567OrderKey (epoch seq : Nat) : Nat := epoch * (257) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 256 →
    PDtls13Replay2567OrderKey e1 s1 < PDtls13Replay2567OrderKey e2 s2

end Autoprize
