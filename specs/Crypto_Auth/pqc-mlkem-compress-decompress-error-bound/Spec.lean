namespace Autoprize

def qVal : Nat := 3329

def compressD (d x : Nat) : Nat :=
  ((2 * x * (2 ^ d) + qVal) / (2 * qVal)) % (2 ^ d)

def decompressD (d y : Nat) : Nat :=
  (2 * y * qVal + (2 ^ d)) / (2 * (2 ^ d))

def validD (d : Nat) : Prop :=
  d = 1 ∨ d = 4 ∨ d = 5 ∨ d = 10 ∨ d = 11

def Statement : Prop :=
  ∀ d x : Nat,
    validD d →
    compressD d x < 2 ^ d ∧
    decompressD d (compressD d x) < qVal

end Autoprize