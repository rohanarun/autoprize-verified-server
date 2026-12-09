-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1073)

import Spec

namespace Autoprize

theorem cond_false_revoked {now : Nat} {s : GateState} {r : JwtReq}
    (hmem : r.jti ∈ s.revoked) :
    (r.sigOk && decide (now < r.exp) && !(s.revoked.contains r.jti) && r.hasPerm) = false := by
  have hc : (s.revoked.contains r.jti) = true := List.contains_iff_mem.mpr hmem
  rw [hc]
  simp

theorem cond_false_expired {now : Nat} {s : GateState} {r : JwtReq}
    (hexp : r.exp ≤ now) :
    (r.sigOk && decide (now < r.exp) && !(s.revoked.contains r.jti) && r.hasPerm) = false := by
  have hd : decide (now < r.exp) = false := decide_eq_false_iff_not.mpr (by omega)
  rw [hd]
  simp

theorem cond_false_after_revoke {now : Nat} {s : GateState} {r : JwtReq} :
    (r.sigOk && decide (now < r.exp) && !((revokeJti s r.jti).revoked.contains r.jti)
      && r.hasPerm) = false := by
  have hc : ((revokeJti s r.jti).revoked.contains r.jti) = true := by
    simp [revokeJti]
  rw [hc]
  simp

end Autoprize

theorem solution : Autoprize.Statement := by
  intro now s r
  refine ⟨?_, ?_, ?_⟩
  · intro hmem
    simp only [Autoprize.handleJwt]
    rw [if_neg (by rw [Autoprize.cond_false_revoked hmem]; simp)]
  · intro hexp
    simp only [Autoprize.handleJwt]
    rw [if_neg (by rw [Autoprize.cond_false_expired hexp]; simp)]
  · simp only [Autoprize.handleJwt]
    rw [if_neg (by rw [Autoprize.cond_false_after_revoke]; simp)]
