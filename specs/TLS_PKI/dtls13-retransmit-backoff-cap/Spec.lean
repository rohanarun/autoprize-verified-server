namespace Autoprize

def dtlsBackoff : Nat → Nat
  | 0 => 1000
  | n + 1 => min (2 * dtlsBackoff n) 60000

def Statement : Prop :=
  ∀ n : Nat,
    1000 ≤ dtlsBackoff n ∧
    dtlsBackoff n ≤ 60000 ∧
    dtlsBackoff n ≤ dtlsBackoff (n + 1)

end Autoprize