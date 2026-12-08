-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: jrobert1430-cyber (proof #97)

import Spec
open Autoprize

private theorem inclusion_aux
    (H : HashFn)
    (hLeafInj : ∀ a b, H.hLeaf a = H.hLeaf b -> a = b)
    (hNodeInj : ∀ a1 a2 b1 b2, H.hNode a1 a2 = H.hNode b1 b2 -> a1 = b1 ∧ a2 = b2)
    (hDisj : ∀ a b1 b2, H.hLeaf a ≠ H.hNode b1 b2)
    (leafData : Nat) :
    ∀ (proof : List (Dir × Nat)) (t : MerkleTree),
      evalProof H leafData proof = merkleRoot H t ->
      getLeaf t (proof.map Prod.fst) = some leafData
  | [], .leaf d, h => by
      simp only [evalProof, merkleRoot] at h
      have heq := hLeafInj leafData d h
      simp [getLeaf, heq]
  | [], .branch l r, h => by
      simp only [evalProof, merkleRoot] at h
      exact False.elim (hDisj leafData (merkleRoot H l) (merkleRoot H r) h)
  | (dir, sib) :: rest, .leaf d, h => by
      cases dir <;> simp only [evalProof, merkleRoot] at h
      · exact False.elim (hDisj d (evalProof H leafData rest) sib h.symm)
      · exact False.elim (hDisj d sib (evalProof H leafData rest) h.symm)
  | (dir, sib) :: rest, .branch l r, h => by
      cases dir <;> simp only [evalProof, merkleRoot] at h
      · have ⟨hl, _⟩ := hNodeInj _ _ _ _ h
        simpa [getLeaf] using inclusion_aux H hLeafInj hNodeInj hDisj leafData rest l hl
      · have ⟨_, hr⟩ := hNodeInj _ _ _ _ h
        simpa [getLeaf] using inclusion_aux H hLeafInj hNodeInj hDisj leafData rest r hr

theorem solution : Statement := by
  intro H t leafData proof hLeafInj hNodeInj hDisj hEq
  exact inclusion_aux H hLeafInj hNodeInj hDisj leafData proof t hEq