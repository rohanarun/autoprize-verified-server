-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #709)

import Spec
open Autoprize

theorem part1 (d1 d2 now : Nat) (leaf : LeafCert)
    (h : d1 <= d2) (hacc : rootAccepts (some d1) now leaf = true) :
    rootAccepts (some d2) now leaf = true := by
  simp [rootAccepts] at hacc ⊢
  first
    | omega
    | grind
    | (obtain ⟨⟨h1, h2⟩, h3⟩ := hacc
       exact ⟨⟨h1, h2⟩, by omega⟩)

theorem part2 (d now : Nat) (leaf : LeafCert)
    (hacc : rootAccepts (some d) now leaf = true) :
    rootAccepts none now leaf = true := by
  simp [rootAccepts] at hacc ⊢
  first
    | omega
    | grind
    | (obtain ⟨⟨h1, h2⟩, _⟩ := hacc
       exact ⟨h1, h2⟩)

theorem part3 (d now : Nat) (leaf : LeafCert)
    (h : d <= leaf.notBefore) :
    rootAccepts (some d) now leaf = false := by
  cases hb : rootAccepts (some d) now leaf with
  | false => rfl
  | true =>
    exfalso
    simp [rootAccepts] at hb
    first
      | omega
      | grind

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro d1 d2 now leaf h hacc
    exact part1 d1 d2 now leaf h hacc
  · intro d now leaf hacc
    exact part2 d now leaf hacc
  · intro d now leaf h
    exact part3 d now leaf h
