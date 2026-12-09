-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1071)

import Spec

namespace Autoprize

theorem step_keeps (wal : List (Nat × Nat)) (k v : Nat) (h : distinctKeys wal) :
    distinctKeys (stepHttpWal wal (k, v)) := by
  by_cases hk : hasKey k wal = true
  · rw [stepHttpWal, if_pos hk]
    exact h
  · have hkf : hasKey k wal = false := by
      cases hkl : hasKey k wal with
      | true => exact absurd hkl hk
      | false => rfl
    rw [stepHttpWal, if_neg hk]
    simp only [distinctKeys]
    exact ⟨hkf, h⟩

theorem step_idem (wal : List (Nat × Nat)) (k v : Nat) (hk : hasKey k wal = true) :
    stepHttpWal wal (k, v) = wal := by
  rw [stepHttpWal, if_pos hk]

theorem run_distinct : ∀ (reqs : List (Nat × Nat)) (wal : List (Nat × Nat)),
    distinctKeys wal → distinctKeys (reqs.foldl stepHttpWal wal)
  | [], wal, h => h
  | r :: rs, wal, h => run_distinct rs (stepHttpWal wal r) (step_keeps wal r.1 r.2 h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro reqs
  dsimp only [Autoprize.runHttpWal]
  constructor
  · exact Autoprize.run_distinct reqs [] trivial
  · intro k v hk
    exact Autoprize.step_idem _ k v hk
