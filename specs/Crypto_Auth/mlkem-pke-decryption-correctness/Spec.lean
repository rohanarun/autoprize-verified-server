namespace Autoprize

def q : Int := 3329
def halfQ : Int := 1665

abbrev Poly := Fin 128 -> Int

def polyAdd (a b : Poly) : Poly :=
  fun i => (a i + b i) % q

def polySub (a b : Poly) : Poly :=
  fun i => (a i - b i) % q

def sumInt : Nat -> (Nat -> Int) -> Int
  | 0, _ => 0
  | n + 1, g => sumInt n g + g n

/-- Exact negacyclic polynomial multiplication in Z_3329[X]/(X^128 + 1). -/
def polyMul (a b : Poly) : Poly :=
  fun i =>
    let pos := sumInt (i.1 + 1) (fun j =>
      if hj : j < 128 then
        if hm : i.1 - j < 128 then a ⟨j, hj⟩ * b ⟨i.1 - j, hm⟩ else 0
      else 0)
    let neg := sumInt (127 - i.1) (fun t =>
      let j := i.1 + 1 + t
      if hj : j < 128 then
        if hm : 128 + i.1 - j < 128 then a ⟨j, hj⟩ * b ⟨128 + i.1 - j, hm⟩ else 0
      else 0)
    (pos - neg) % q

/-- Rank-2 module-LWE dot product over R_q (ML-KEM-512). -/
def dot2 (u v : Poly × Poly) : Poly :=
  polyAdd (polyMul u.1 v.1) (polyMul u.2 v.2)

/-- 2x2 matrix-vector product A * s over R_q. -/
def matVec2 (A : (Poly × Poly) × (Poly × Poly)) (s : Poly × Poly) : Poly × Poly :=
  (dot2 A.1 s, dot2 A.2 s)

/-- Transpose of a 2x2 matrix over R_q. -/
def matT2 (A : (Poly × Poly) × (Poly × Poly)) : (Poly × Poly) × (Poly × Poly) :=
  ((A.1.1, A.2.1), (A.1.2, A.2.2))

def vecAdd2 (u v : Poly × Poly) : Poly × Poly :=
  (polyAdd u.1 v.1, polyAdd u.2 v.2)

def encodeMsg (m : Fin 128 -> Bool) : Poly :=
  fun i => if m i then halfQ else 0

/-- FIPS 203 Compress_1: maps a residue in [0, 3328] back to a message bit. -/
def compress1 (x : Int) : Bool :=
  (((x % q) * 2 + 1664) / q) % 2 == 1

/-- Centered representative modulo 3329 in (-1664, 1664]. -/
def centered (x : Int) : Int :=
  let r := x % q
  if r > 1664 then r - q else r

/-- End-to-End ML-KEM-512 PKE Decryption Correctness Theorem. -/
def Statement : Prop :=
  ∀ (A : (Poly × Poly) × (Poly × Poly))
    (s e r e1 : Poly × Poly)
    (e2 : Poly)
    (m : Fin 128 -> Bool),
    let t := vecAdd2 (matVec2 A s) e
    let u := vecAdd2 (matVec2 (matT2 A) r) e1
    let v := polyAdd (polyAdd (dot2 t r) e2) (encodeMsg m)
    let noise := polySub (polyAdd (dot2 e r) e2) (dot2 s e1)
    (∀ i : Fin 128, -831 ≤ centered (noise i) ∧ centered (noise i) ≤ 831) ->
    ∀ i : Fin 128, compress1 (polySub v (dot2 s u) i) = m i

end Autoprize
