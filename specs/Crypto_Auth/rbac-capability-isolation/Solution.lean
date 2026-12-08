-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #108)

import Spec
open Autoprize

namespace AutoprizeSol

def Inv (rt : Nat → Nat) (s : State) : Prop :=
  s.resTenant = rt ∧
  (∀ cid c, s.caps cid = some c ->
    ∃ root, s.caps c.rootId = some root ∧ root.tenant = c.tenant ∧ subsetPerms c.perms root.perms) ∧
  (∀ cid resId perm, (cid, resId, perm) ∈ s.authorized ->
    ∃ c root, s.caps cid = some c ∧ s.caps c.rootId = some root ∧
      root.tenant = rt resId ∧ root.perms perm = true)

theorem lift_caps (caps : Nat → Option Cap) (k : Nat) (y : Cap) (hFresh : caps k = none)
    (i : Nat) (x : Cap) (h : caps i = some x) :
    (if i = k then some y else caps i) = some x := by
  by_cases hi : i = k
  · subst hi
    rw [hFresh] at h
    cases h
  · simp [hi, h]

theorem subset_trans (a b c : Nat → Bool) (h1 : subsetPerms a b) (h2 : subsetPerms b c) :
    subsetPerms a c := fun p hp => h2 p (h1 p hp)

theorem subset_refl (a : Nat → Bool) : subsetPerms a a := fun _ hp => hp

theorem inv_init (rt : Nat → Nat) : Inv rt (initState rt) := by
  unfold Inv
  refine ⟨rfl, ?_, ?_⟩
  · intro cid c h
    simp [initState] at h
  · intro cid resId perm h
    simp [initState] at h

theorem inv_step (rt : Nat → Nat) (s s' : State) (hs : Step s s') : Inv rt s → Inv rt s' := by
  cases hs with
  | mintRoot cid tenant perms hFresh hNotRev =>
    intro hI
    unfold Inv at hI ⊢
    obtain ⟨hrt, h1, h2⟩ := hI
    refine ⟨hrt, ?_, ?_⟩
    · intro i c hc
      have hc2 : (if i = cid then some ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) else s.caps i) = some c := hc
      by_cases hi : i = cid
      · rw [if_pos hi] at hc2
        cases hc2
        refine ⟨{ capId := cid, tenant := tenant, rootId := cid, perms := perms }, ?_, rfl, subset_refl _⟩
        show (if cid = cid then some ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) else s.caps cid) = some ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap)
        simp
      · rw [if_neg hi] at hc2
        obtain ⟨root, hr, ht, hp⟩ := h1 i c hc2
        refine ⟨root, ?_, ht, hp⟩
        show (if c.rootId = cid then some ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) else s.caps c.rootId) = some root
        exact lift_caps s.caps cid ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) hFresh _ _ hr
    · intro i r p hm
      have hm2 : (i, r, p) ∈ s.authorized := hm
      obtain ⟨c, root, hc, hr, ht, hp⟩ := h2 i r p hm2
      refine ⟨c, root, ?_, ?_, ht, hp⟩
      · show (if i = cid then some ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) else s.caps i) = some c
        exact lift_caps s.caps cid ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) hFresh _ _ hc
      · show (if c.rootId = cid then some ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) else s.caps c.rootId) = some root
        exact lift_caps s.caps cid ({ capId := cid, tenant := tenant, rootId := cid, perms := perms } : Cap) hFresh _ _ hr
  | delegate parent newId childPerms hParent hActive hRootActive hFresh hNotRev hAtten =>
    intro hI
    unfold Inv at hI ⊢
    obtain ⟨hrt, h1, h2⟩ := hI
    refine ⟨hrt, ?_, ?_⟩
    · intro i c hc
      have hc2 : (if i = newId then some ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) else s.caps i) = some c := hc
      by_cases hi : i = newId
      · rw [if_pos hi] at hc2
        cases hc2
        obtain ⟨root, hr, ht, hp⟩ := h1 parent.capId parent hParent
        refine ⟨root, ?_, ht, subset_trans childPerms parent.perms root.perms hAtten hp⟩
        show (if parent.rootId = newId then some ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) else s.caps parent.rootId) = some root
        exact lift_caps s.caps newId ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) hFresh _ _ hr
      · rw [if_neg hi] at hc2
        obtain ⟨root, hr, ht, hp⟩ := h1 i c hc2
        refine ⟨root, ?_, ht, hp⟩
        show (if c.rootId = newId then some ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) else s.caps c.rootId) = some root
        exact lift_caps s.caps newId ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) hFresh _ _ hr
    · intro i r p hm
      have hm2 : (i, r, p) ∈ s.authorized := hm
      obtain ⟨c, root, hc, hr, ht, hp⟩ := h2 i r p hm2
      refine ⟨c, root, ?_, ?_, ht, hp⟩
      · show (if i = newId then some ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) else s.caps i) = some c
        exact lift_caps s.caps newId ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) hFresh _ _ hc
      · show (if c.rootId = newId then some ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) else s.caps c.rootId) = some root
        exact lift_caps s.caps newId ({ capId := newId, tenant := parent.tenant, rootId := parent.rootId, perms := childPerms } : Cap) hFresh _ _ hr
  | revoke cid =>
    intro hI
    unfold Inv at hI ⊢
    obtain ⟨hrt, h1, h2⟩ := hI
    exact ⟨hrt, h1, h2⟩
  | access c resId perm hCap hNotRev hRootNotRev hSameTenant hPerm =>
    intro hI
    unfold Inv at hI ⊢
    obtain ⟨hrt, h1, h2⟩ := hI
    refine ⟨hrt, h1, ?_⟩
    intro i r p hm
    have hm2 : (i, r, p) ∈ (c.capId, resId, perm) :: s.authorized := hm
    rcases List.mem_cons.mp hm2 with hm3 | hm3
    · simp only [Prod.mk.injEq] at hm3
      obtain ⟨rfl, rfl, rfl⟩ := hm3
      obtain ⟨root, hr, ht, hp⟩ := h1 c.capId c hCap
      refine ⟨c, root, hCap, hr, ?_, hp p hPerm⟩
      rw [ht, hSameTenant, hrt]
    · exact h2 i r p hm3

theorem inv_reach (rt : Nat → Nat) (s : State) (h : Reachable rt s) : Inv rt s := by
  induction h with
  | init => exact inv_init rt
  | step _ hs ih => exact inv_step rt _ _ hs ih

end AutoprizeSol

theorem solution : Statement := by
  intro rt s h
  have hI := AutoprizeSol.inv_reach rt s h
  unfold AutoprizeSol.Inv at hI
  obtain ⟨_, h1, h2⟩ := hI
  exact ⟨h1, h2⟩
