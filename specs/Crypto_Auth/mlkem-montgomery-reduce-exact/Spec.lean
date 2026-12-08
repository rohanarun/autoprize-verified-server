namespace Autoprize

def q : Int := 3329
def qinv : Int := -3327
def r2 : Int := 1353   -- 2^32 mod 3329

/-- Signed 16-bit wraparound into [-32768, 32767]. -/
def toInt16 (x : Int) : Int :=
  let r := x % 65536
  if r ≥ 32768 then r - 65536 else r

/-- ML-KEM signed Montgomery reduction: computes a * 2^(-16) mod 3329. -/
def montReduce (a : Int) : Int :=
  let t := toInt16 (a * qinv)
  (a - t * q) / 65536

/-- ML-KEM signed Montgomery multiplication followed by conversion out of Montgomery form via R^2. -/
def montMul (a b : Int) : Int :=
  montReduce (montReduce (a * b) * r2)

/-- Exactness and strict range bounds of ML-KEM signed Montgomery reduction & multiplication. -/
def Statement : Prop :=
  (∀ a : Int, -q * 32768 ≤ a -> a < q * 32768 ->
    (montReduce a * 65536) % q = a % q ∧ -q < montReduce a ∧ montReduce a < q) ∧
  (∀ a b : Int, -q < a -> a < q -> -q < b -> b < q ->
    montMul a b % q = (a * b) % q ∧ -q < montMul a b ∧ montMul a b < q)

end Autoprize
