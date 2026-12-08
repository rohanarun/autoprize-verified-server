namespace Autoprize

def q : Int := 8380417
def gamma2 : Int := 95232    -- (q - 1) / 88

/-- Centered remainder mod alpha in (-alpha/2, alpha/2]. -/
def modPM (r alpha : Int) : Int :=
  let rem := r % alpha
  if rem > alpha / 2 then rem - alpha else rem

/-- FIPS 204 Algorithm 36: Decompose(r) -> (r1, r0). -/
def decompose (r : Int) : Int × Int :=
  let r0 := modPM r (2 * gamma2)
  if r - r0 = q - 1 then (0, r0 - 1)
  else ((r - r0) / (2 * gamma2), r0)

/-- FIPS 204 Algorithm 35: Power2Round(r) -> (r1, r0) with d = 13. -/
def power2Round (r : Int) : Int × Int :=
  let r0 := modPM r 8192
  ((r - r0) / 8192, r0)

/-- Exact reconstruction and tight FIPS 204 bounds for all 0 <= r < 8380417. -/
def Statement : Prop :=
  ∀ r : Int, 0 ≤ r -> r < q ->
    let d := decompose r
    let p := power2Round r
    (d.1 * (2 * gamma2) + d.2) % q = r ∧
    -gamma2 ≤ d.2 ∧ d.2 ≤ gamma2 ∧
    0 ≤ d.1 ∧ d.1 < 44 ∧
    p.1 * 8192 + p.2 = r ∧
    -4096 < p.2 ∧ p.2 ≤ 4096

end Autoprize
