-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #125)

import Spec
open Autoprize

def CacheInv (eb : Nat → Nat → Nat) (ns : Nat → Bool) (s : State) : Prop :=
  s.etagBody = eb ∧ s.noStore = ns ∧
  (∀ url, ns url = true → s.cache url = none) ∧
  (∀ url ce, s.cache url = some ce → ce.body = eb url ce.etag) ∧
  (∀ url et b, (url, et, b) ∈ s.served → b = eb url et)

theorem cacheInv_init (eb : Nat → Nat → Nat) (ns : Nat → Bool) :
    CacheInv eb ns (initState eb ns) := by
  refine ⟨rfl, rfl, ?_, ?_, ?_⟩
  · intro url _
    rfl
  · intro url ce h
    simp [initState] at h
  · intro url et b h
    simp [initState] at h

theorem fetch_cache_other (s : State) (url u : Nat) (h : ¬ u = url) :
    (doFetchAndCache s url).cache u = s.cache u := by
  simp [doFetchAndCache, h]

theorem fetch_cache_ns (s : State) (url : Nat) (h : s.noStore url = true) :
    (doFetchAndCache s url).cache url = s.cache url := by
  simp [doFetchAndCache, h]

theorem fetch_cache_store (s : State) (url : Nat) (h : s.noStore url = false) :
    (doFetchAndCache s url).cache url =
      some { etag := s.originEtag url, body := s.etagBody url (s.originEtag url) } := by
  simp [doFetchAndCache, h]

theorem fetch_served (s : State) (url : Nat) :
    (doFetchAndCache s url).served =
      (url, s.originEtag url, s.etagBody url (s.originEtag url)) :: s.served := rfl

theorem inv_update (eb : Nat → Nat → Nat) (ns : Nat → Bool) (s : State) (url newEtag : Nat)
    (h : CacheInv eb ns s) :
    CacheInv eb ns { s with originEtag := fun u => if u = url then newEtag else s.originEtag u } := by
  obtain ⟨a, b, c, d, e⟩ := h
  exact ⟨a, b, c, d, e⟩

theorem inv_fetch (eb : Nat → Nat → Nat) (ns : Nat → Bool) (s : State) (url : Nat)
    (h : CacheInv eb ns s) : CacheInv eb ns (doFetchAndCache s url) := by
  obtain ⟨hE, hN, h1, h2, h3⟩ := h
  subst hE
  subst hN
  refine ⟨rfl, rfl, ?_, ?_, ?_⟩
  · intro u hu
    by_cases hu' : u = url
    · rw [hu'] at hu ⊢
      rw [fetch_cache_ns s url hu]
      exact h1 url hu
    · rw [fetch_cache_other s url u hu']
      exact h1 u hu
  · intro u ce hc
    by_cases hu' : u = url
    · rw [hu'] at hc ⊢
      cases hb : s.noStore url
      · rw [fetch_cache_store s url hb] at hc
        cases hc
        rfl
      · rw [fetch_cache_ns s url hb] at hc
        exact h2 url ce hc
    · rw [fetch_cache_other s url u hu'] at hc
      exact h2 u ce hc
  · intro u et b hm
    rw [fetch_served] at hm
    rcases List.mem_cons.mp hm with hm | hm
    · simp only [Prod.mk.injEq] at hm
      obtain ⟨rfl, rfl, rfl⟩ := hm
      rfl
    · exact h3 u et b hm

theorem inv_serve (eb : Nat → Nat → Nat) (ns : Nat → Bool) (s : State) (url : Nat)
    (ce : CacheEntry) (hHit : s.cache url = some ce)
    (h : CacheInv eb ns s) :
    CacheInv eb ns { s with served := (url, ce.etag, ce.body) :: s.served } := by
  obtain ⟨hE, hN, h1, h2, h3⟩ := h
  refine ⟨hE, hN, h1, h2, ?_⟩
  intro u et b hm
  have hm' : (u, et, b) = (url, ce.etag, ce.body) ∨ (u, et, b) ∈ s.served :=
    List.mem_cons.mp hm
  rcases hm' with hm' | hm'
  · simp only [Prod.mk.injEq] at hm'
    obtain ⟨rfl, rfl, rfl⟩ := hm'
    exact h2 _ _ hHit
  · exact h3 u et b hm'

theorem inv_evict (eb : Nat → Nat → Nat) (ns : Nat → Bool) (s : State) (url : Nat)
    (h : CacheInv eb ns s) :
    CacheInv eb ns { s with cache := fun u => if u = url then none else s.cache u } := by
  obtain ⟨hE, hN, h1, h2, h3⟩ := h
  refine ⟨hE, hN, ?_, ?_, h3⟩
  · intro u hu
    show (if u = url then none else s.cache u) = none
    by_cases hu' : u = url
    · simp [hu']
    · simp [hu', h1 u hu]
  · intro u ce hc
    change (if u = url then none else s.cache u) = some ce at hc
    by_cases hu' : u = url
    · simp [hu'] at hc
    · simp [hu'] at hc
      exact h2 u ce hc

theorem cacheInv_reach (eb : Nat → Nat → Nat) (ns : Nat → Bool) (s : State)
    (hr : Reachable eb ns s) : CacheInv eb ns s := by
  induction hr with
  | init => exact cacheInv_init eb ns
  | step _ hs ih =>
    cases hs with
    | originUpdate url newEtag hNew => exact inv_update eb ns _ url newEtag ih
    | fetchAndCache url => exact inv_fetch eb ns _ url ih
    | serveCacheHit url ce hHit hFresh => exact inv_serve eb ns _ url ce hHit ih
    | evict url => exact inv_evict eb ns _ url ih

theorem solution : Statement := by
  intro eb ns s hr
  have h := cacheInv_reach eb ns s hr
  obtain ⟨_, _, h1, h2, h3⟩ := h
  exact ⟨h1, h2, h3⟩
