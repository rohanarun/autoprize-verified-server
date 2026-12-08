namespace Autoprize

def q : Nat := 3329

def compress (d x : Nat) : Nat :=
  ((x * (2 ^ d) + q / 2) / q) % (2 ^ d)

def decompress (d y : Nat) : Nat :=
  (y * q + 2 ^ (d - 1)) / (2 ^ d)

/-- Circular distance between a and b modulo q. -/
def circDist (a b : Nat) : Nat :=
  let d1 := (a + q - b % q) % q
  let d2 := (b % q + q - a % q) % q
  min d1 d2

/-- FIPS 203 §4.2.1 Compress_d / Decompress_d rounding-error bound for all 1 <= d <= 11 and x < 3329. -/
def Statement : Prop :=
  ∀ (d x : Nat),
    1 ≤ d -> d ≤ 11 -> x < q ->
    circDist x (decompress d (compress d x)) ≤ (q + 2 ^ d) / (2 ^ (d + 1))

end Autoprize
