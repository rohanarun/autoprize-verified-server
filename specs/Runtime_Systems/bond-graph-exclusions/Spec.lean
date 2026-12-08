namespace Autoprize

/-- A covalent bond between two atom indices in a molecular graph
(from virtual-human's vh.graph verification of vh.molecular AMBER exclusions). -/
structure Bond where
  a : Nat
  b : Nat

/-- Undirected bond adjacency. -/
def BondAdj (bonds : List Bond) (u v : Nat) : Prop :=
  ⟨u, v⟩ ∈ bonds ∨ ⟨v, u⟩ ∈ bonds

/-- `WithinDist bonds d u v` holds when atom `v` is reachable from atom `u` in at most `d` covalent bonds
(used with `d = 3` to define 1-2, 1-3, and 1-4 nonbonded force-field exclusions). -/
inductive WithinDist (bonds : List Bond) : Nat → Nat → Nat → Prop where
  | refl (d u : Nat) : WithinDist bonds d u u
  | step (d u w v : Nat) : BondAdj bonds u w → WithinDist bonds d w v → WithinDist bonds (d + 1) u v

/-- Soundness properties of bounded-distance molecular bond exclusions:
1. Monotonicity in bond distance `d`.
2. Symmetry: exclusion pairs are undirected (`u` excludes `v` iff `v` excludes `u`).
3. Composition (triangle inequality): paths of length ≤ d₁ and ≤ d₂ compose to ≤ d₁ + d₂. -/
def Statement : Prop :=
  (∀ (bonds : List Bond) (d₁ d₂ u v : Nat),
    d₁ ≤ d₂ → WithinDist bonds d₁ u v → WithinDist bonds d₂ u v) ∧
  (∀ (bonds : List Bond) (d u v : Nat),
    WithinDist bonds d u v → WithinDist bonds d v u) ∧
  (∀ (bonds : List Bond) (d₁ d₂ u w v : Nat),
    WithinDist bonds d₁ u w → WithinDist bonds d₂ w v → WithinDist bonds (d₁ + d₂) u v)

end Autoprize
