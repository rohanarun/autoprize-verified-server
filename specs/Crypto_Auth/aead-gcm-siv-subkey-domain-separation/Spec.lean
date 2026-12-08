namespace Autoprize

inductive GcmSivKeySize where
  | bits128
  | bits256

def authCounters : List Nat := [0, 1]

def encCounters : GcmSivKeySize → List Nat
  | .bits128 => [2, 3]
  | .bits256 => [2, 3, 4, 5]

def Statement : Prop :=
  ∀ (ks : GcmSivKeySize) (c : Nat),
    (c ∈ authCounters → c ∉ encCounters ks) ∧
    (c ∈ encCounters ks → c ∉ authCounters) ∧
    (authCounters.length = 2) ∧
    (encCounters ks).length ≥ 2

end Autoprize