-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #166)

import Spec
open Autoprize

theorem safe_mem_ne (bs : List UInt8) (h : safeCookieVal bs = true) (b : UInt8) (hb : b ∈ bs) :
    b ≠ semi ∧ b ≠ cr ∧ b ≠ lf := by
  unfold safeCookieVal at h
  simp only [Bool.and_eq_true, List.all_eq_true] at h
  have hx := h.2 b hb
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩ <;> subst e <;> simp at hx

theorem safe_not_semi (bs : List UInt8) (h : safeCookieVal bs = true) : semi ∉ bs :=
  fun hm => (safe_mem_ne bs h semi hm).1 rfl

theorem safe_not_cr (bs : List UInt8) (h : safeCookieVal bs = true) : cr ∉ bs :=
  fun hm => (safe_mem_ne bs h cr hm).2.1 rfl

theorem safe_not_lf (bs : List UInt8) (h : safeCookieVal bs = true) : lf ∉ bs :=
  fun hm => (safe_mem_ne bs h lf hm).2.2 rfl

theorem build_some (val : List UInt8) (c : Cookie) (h : buildSessionCookie val = some c) :
    safeCookieVal val = true ∧
      c = { val := val, httpOnly := true, secure := true, sameSite := true } := by
  unfold buildSessionCookie at h
  by_cases hs : safeCookieVal val = true
  · rw [if_pos hs] at h
    exact ⟨hs, (Option.some.inj h).symm⟩
  · rw [if_neg hs] at h
    exact absurd h (by simp)

theorem build_none (val : List UInt8) (h : safeCookieVal val = false) :
    buildSessionCookie val = none := by
  unfold buildSessionCookie
  simp [h]

theorem solution : Statement := by
  intro val
  refine ⟨?_, ?_⟩
  · intro c hc
    obtain ⟨hs, rfl⟩ := build_some val c hc
    exact ⟨rfl, rfl, rfl, safe_not_semi val hs, safe_not_cr val hs, safe_not_lf val hs⟩
  · intro hm
    apply build_none
    cases hs : safeCookieVal val with
    | false => rfl
    | true =>
      exfalso
      rcases hm with hm | hm | hm
      · exact safe_not_semi val hs hm
      · exact safe_not_cr val hs hm
      · exact safe_not_lf val hs hm
