-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #924)

import Spec

theorem solution : Autoprize.Statement := by
  intro streamId n i j
  constructor
  · intro hi hj h
    have hidx := congrArg Autoprize.ChunkNonce.index h
    simpa [Autoprize.mkChunkNonce] using hidx
  · intro k h1 h2 h
    have his := congrArg Autoprize.ChunkNonce.isFinal h
    have hk : k - 1 + 1 = k := by omega
    simp only [Autoprize.mkChunkNonce] at his
    rw [hk] at his
    have hkk : (k == k) = true := by simp
    rw [hkk] at his
    have hkn : k = n := beq_iff_eq.mp his
    omega
