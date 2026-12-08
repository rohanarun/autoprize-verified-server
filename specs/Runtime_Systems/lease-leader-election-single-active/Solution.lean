-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #150)

import Spec
open Autoprize

namespace Autoprize

structure Inv (s : State) : Prop where
  acts : ∀ x ∈ s.active, x.1 ≤ s.now ∧ ∃ l, s.lease = some l ∧
    (x.2 = l.holder ∨ x.1 < s.now) ∧ (x.2 = l.holder → x.1 < l.expiresAt)
  pw : ∀ t h1 h2, (t, h1) ∈ s.active → (t, h2) ∈ s.active → h1 = h2

theorem inv_init : Inv initState := by
  refine ⟨?_, ?_⟩
  · intro x hx
    simp [initState] at hx
  · intro t h1 h2 hx _
    simp [initState] at hx

theorem inv_tick (s : State) (dt : Nat) (hI : Inv s) :
    Inv { s with now := s.now + dt } := by
  obtain ⟨hA, hP⟩ := hI
  refine ⟨?_, ?_⟩
  · intro x hx
    have hx' : x ∈ s.active := hx
    obtain ⟨h1, l, hl, h2, h3⟩ := hA x hx'
    have h1' : x.1 ≤ s.now + dt := by omega
    refine ⟨h1', l, hl, ?_, h3⟩
    rcases h2 with h2 | h2
    · exact Or.inl h2
    · have h2' : x.1 < s.now + dt := by omega
      exact Or.inr h2'
  · intro t h1 h2 m1 m2
    exact hP t h1 h2 m1 m2

theorem inv_acquire (s : State) (h ttl : Nat) (hPos : ttl ≥ 1)
    (hExp : ∀ l, s.lease = some l → l.expiresAt ≤ s.now) (hI : Inv s) :
    Inv { s with lease := some { holder := h, expiresAt := s.now + ttl } } := by
  obtain ⟨hA, hP⟩ := hI
  refine ⟨?_, ?_⟩
  · intro x hx
    have hx' : x ∈ s.active := hx
    obtain ⟨h1, l, hl, h2, h3⟩ := hA x hx'
    have he : l.expiresAt ≤ s.now := hExp l hl
    have hlt : x.1 < s.now := by
      by_cases hc : x.2 = l.holder
      · exact Nat.lt_of_lt_of_le (h3 hc) he
      · rcases h2 with h2 | h2
        · exact absurd h2 hc
        · exact h2
    have hlt2 : x.1 < s.now + ttl := by omega
    exact ⟨h1, { holder := h, expiresAt := s.now + ttl }, rfl, Or.inr hlt, fun _ => hlt2⟩
  · intro t h1 h2 m1 m2
    exact hP t h1 h2 m1 m2

theorem inv_renew (s : State) (l : Lease) (ttl : Nat)
    (hCur : s.lease = some l) (hValid : s.now < l.expiresAt) (hPos : ttl ≥ 1)
    (hI : Inv s) :
    Inv { s with lease := some { holder := l.holder, expiresAt := s.now + ttl } } := by
  obtain ⟨hA, hP⟩ := hI
  refine ⟨?_, ?_⟩
  · intro x hx
    have hx' : x ∈ s.active := hx
    obtain ⟨h1, l', hl', h2, _⟩ := hA x hx'
    have hll : l = l' := Option.some.inj (hCur.symm.trans hl')
    rw [← hll] at h2
    have hlt2 : x.1 < s.now + ttl := by omega
    exact ⟨h1, { holder := l.holder, expiresAt := s.now + ttl }, rfl, h2, fun _ => hlt2⟩
  · intro t h1 h2 m1 m2
    exact hP t h1 h2 m1 m2

theorem inv_act (s : State) (l : Lease)
    (hCur : s.lease = some l) (hValid : s.now < l.expiresAt) (hI : Inv s) :
    Inv { s with active := (s.now, l.holder) :: s.active } := by
  obtain ⟨hA, hP⟩ := hI
  have key : ∀ t h, (t, h) ∈ s.active → t = s.now → h = l.holder := by
    intro t h m ht
    obtain ⟨_, l', hl', h2', _⟩ := hA _ m
    have hll : l = l' := Option.some.inj (hCur.symm.trans hl')
    rw [← hll] at h2'
    rcases h2' with e | e
    · exact e
    · have e' : t < s.now := e
      omega
  refine ⟨?_, ?_⟩
  · intro x hx
    have hx' : x ∈ (s.now, l.holder) :: s.active := hx
    rcases List.mem_cons.mp hx' with e | m
    · rw [e]
      exact ⟨Nat.le_refl _, l, hCur, Or.inl rfl, fun _ => hValid⟩
    · exact hA x m
  · intro t h1 h2 m1 m2
    have m1' : (t, h1) ∈ (s.now, l.holder) :: s.active := m1
    have m2' : (t, h2) ∈ (s.now, l.holder) :: s.active := m2
    rcases List.mem_cons.mp m1' with e1 | n1 <;> rcases List.mem_cons.mp m2' with e2 | n2
    · obtain ⟨_, a1⟩ := Prod.mk.inj e1
      obtain ⟨_, a2⟩ := Prod.mk.inj e2
      exact a1.trans a2.symm
    · obtain ⟨ht, a1⟩ := Prod.mk.inj e1
      exact a1.trans (key t h2 n2 ht).symm
    · obtain ⟨ht, a2⟩ := Prod.mk.inj e2
      exact (key t h1 n1 ht).trans a2.symm
    · exact hP t h1 h2 n1 n2

theorem inv_step {s s' : State} (hI : Inv s) (hs : Step s s') : Inv s' := by
  cases hs
  · exact inv_tick _ _ hI
  · exact inv_acquire _ _ _ (by assumption) (by assumption) hI
  · exact inv_renew _ _ _ (by assumption) (by assumption) (by assumption) hI
  · exact inv_act _ _ (by assumption) (by assumption) hI

theorem inv_reach (s : State) (h : Reachable s) : Inv s := by
  induction h
  · exact inv_init
  · exact inv_step (by assumption) (by assumption)

end Autoprize

theorem solution : Statement := by
  intro s hs t h1 h2 m1 m2
  exact (Autoprize.inv_reach s hs).pw t h1 h2 m1 m2
