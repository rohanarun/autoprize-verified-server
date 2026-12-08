namespace Autoprize

def q : Int := 8380417
def gamma2 : Int := 95232    -- (q - 1) / 88

def modPM (r alpha : Int) : Int :=
  let rem := r % alpha
  if rem > alpha / 2 then rem - alpha else rem

def decompose (r : Int) : Int × Int :=
  let r' := r % q
  let r0 := modPM r' (2 * gamma2)
  if r' - r0 = q - 1 then (0, r0 - 1)
  else ((r' - r0) / (2 * gamma2), r0)

def highBits (r : Int) : Int :=
  (decompose r).1

def makeHint (z r : Int) : Bool :=
  highBits r != highBits (r + z)

def useHint (h : Bool) (r : Int) : Int :=
  let d := decompose r
  if !h then d.1
  else if d.2 > 0 then (d.1 + 1) % 44
  else (d.1 - 1) % 44

/-- FIPS 204 §8.3 ML-DSA Hint Recovery Theorem: UseHint(MakeHint(z, r), r) = HighBits(r + z). -/
def Statement : Prop :=
  ∀ (r z : Int),
    0 ≤ r -> r < q ->
    -gamma2 ≤ z -> z ≤ gamma2 ->
    useHint (makeHint z r) r = highBits (r + z)

end Autoprize
