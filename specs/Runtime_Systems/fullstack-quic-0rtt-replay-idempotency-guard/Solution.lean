-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1085)

import Spec

namespace Autoprize

def reqK (k : Nat) : EarlyReq :=
  { is0Rtt := true, isSafeMethod := false, idemKey := some k }

theorem admit_none_lem (s : H3State) (req : EarlyReq)
    (h1 : req.is0Rtt = true) (h2 : req.isSafeMethod = false) (h3 : req.idemKey = none) :
    admitH3 s req = (s, false) := by
  cases req with
  | mk r0 rs k =>
      have h0b : r0 = true := h1
      have hsb : rs = false := h2
      have hkb : k = none := h3
      rw [h0b, hsb, hkb]
      rfl

theorem admit_some_lem (s : H3State) (k : Nat) :
    admitH3 s (reqK k) =
      (if s.seenKeys.contains k then (s, false)
       else ({ seenKeys := k :: s.seenKeys, mutationsExec := s.mutationsExec + 1 }, true)) := by
  rfl

theorem admit_no_replay (s : H3State) (k : Nat) :
    (admitH3 s (reqK k)).2 = true →
    (admitH3 (admitH3 s (reqK k)).1 (reqK k)).2 = false := by
  intro hb
  cases hc : s.seenKeys.contains k with
  | true =>
      have hstep : admitH3 s (reqK k) = (s, false) := by
        rw [admit_some_lem, if_pos hc]
      rw [hstep] at hb
      exact absurd hb (by simp)
  | false =>
      have hcont : (k :: s.seenKeys).contains k = true := by
        simp only [List.contains_cons]
        simp
      have hstep : admitH3 s (reqK k) =
          ({ seenKeys := k :: s.seenKeys, mutationsExec := s.mutationsExec + 1 }, true) := by
        rw [admit_some_lem, if_neg (by rw [hc]; decide)]
      have hstep2 : admitH3 ({ seenKeys := k :: s.seenKeys, mutationsExec := s.mutationsExec + 1 } : H3State) (reqK k) =
          ({ seenKeys := k :: s.seenKeys, mutationsExec := s.mutationsExec + 1 }, false) := by
        rw [admit_some_lem, if_pos hcont]
      rw [hstep, hstep2]

end Autoprize

theorem solution : Autoprize.Statement := by
  intro s req
  refine ⟨?_, ?_⟩
  · intro h1 h2 h3
    exact Autoprize.admit_none_lem s req h1 h2 h3
  · intro k heq hb
    subst heq
    exact Autoprize.admit_no_replay s k hb
