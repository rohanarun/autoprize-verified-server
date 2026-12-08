namespace Autoprize

inductive MlKemParam where
  | kem512
  | kem768
  | kem1024

def rawCtBytes (k du dv : Nat) : Nat :=
  32 * (k * du + dv)

def ctBytes : MlKemParam → Nat
  | .kem512  => rawCtBytes 2 10 4
  | .kem768  => rawCtBytes 3 10 4
  | .kem1024 => rawCtBytes 4 11 5

def Statement : Prop :=
  ctBytes .kem512 = 768 ∧
  ctBytes .kem768 = 1088 ∧
  ctBytes .kem1024 = 1568 ∧
  (∀ k1 k2 du1 du2 dv1 dv2 : Nat,
    rawCtBytes k1 du1 dv1 % 32 = 0 ∧
    (k1 ≤ k2 → du1 ≤ du2 → dv1 ≤ dv2 →
      rawCtBytes k1 du1 dv1 ≤ rawCtBytes k2 du2 dv2))

end Autoprize