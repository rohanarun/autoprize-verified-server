namespace Autoprize

/-- ML-KEM (FIPS 203 / Kyber) prime modulus q = 3329 and Barrett multiplier v = floor((2^26 + q/2) / q). -/
def mlkemQ : Int := 3329
def barrettV : Int := 20159
def twoPow25 : Int := 33554432
def twoPow26 : Int := 67108864

/-- Constant-time Barrett modular reduction used in ML-KEM (FIPS 203) to reduce signed 16-bit
polynomial coefficients mod q = 3329 without secret-dependent division or branches. -/
def barrettReduce (a : Int) : Int :=
  let t : Int := (barrettV * a + twoPow25) / twoPow26
  a - t * mlkemQ

/-- For every signed 16-bit integer `a ∈ [-32768, 32767]`, `barrettReduce a`:
1. Is congruent to `a` modulo `q = 3329`.
2. Lies strictly within the centered canonical range `[-1664, 1664]` (`[-q/2, q/2]`). -/
def Statement : Prop :=
  ∀ (a : Int),
    -32768 ≤ a →
    a ≤ 32767 →
    (barrettReduce a) % mlkemQ = a % mlkemQ ∧
    -1664 ≤ barrettReduce a ∧
    barrettReduce a ≤ 1664

end Autoprize
