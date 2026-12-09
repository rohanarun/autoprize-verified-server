-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1087)

import Spec

namespace Autoprize

theorem find_fresh : ∀ (l : List Replica) (s : Nat) (r : Replica),
    findFreshReplica s l = some r → s ≤ r.appliedLsn
  | [], s, r, h => by simp [findFreshReplica] at h
  | r' :: rest, s, r, h => by
      by_cases hc : s ≤ r'.appliedLsn
      · have hf : findFreshReplica s (r' :: rest) = some r' := by
          simp [findFreshReplica, hc]
        rw [hf] at h
        injection h with hr
        subst hr
        exact hc
      · have hf : findFreshReplica s (r' :: rest) = findFreshReplica s rest := by
          simp [findFreshReplica, hc]
        rw [hf] at h
        exact find_fresh rest s r h

end Autoprize

theorem solution : Autoprize.Statement := by
  intro sessionLsn primaryLsn replicas hle
  cases hf : Autoprize.findFreshReplica sessionLsn replicas with
  | none => simpa [Autoprize.routeReadLsn, hf] using hle
  | some r => simpa [Autoprize.routeReadLsn, hf] using Autoprize.find_fresh replicas sessionLsn r hf
