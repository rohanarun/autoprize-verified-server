-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #112)

import Spec
open Autoprize

namespace AutoprizeSol

theorem inv_routed : ∀ s : State, Reachable s →
    ∀ cid sid, (cid, sid) ∈ s.routed →
      s.cidOwner cid = some sid ∧ ∃ sess, s.sessions sid = some sess := by
  intro s h
  induction h with
  | init =>
    intro cid sid hm
    simp [initState] at hm
  | step _ hst ih =>
    cases hst with
    | openSession sid0 cid0 peer hFS hFC hNR =>
      intro cid sid hm
      obtain ⟨h1, sess, h2⟩ := ih cid sid hm
      refine ⟨?_, ?_⟩
      · by_cases hc : cid = cid0
        · subst hc
          rw [hFC] at h1
          exact absurd h1 (by simp)
        · simp [hc, h1]
      · by_cases hi : sid = sid0
        · exact ⟨{ sid := sid0, peer := peer }, by simp [hi]⟩
        · exact ⟨sess, by simp [hi, h2]⟩
    | issueCID sid0 newCid sess0 hSess hFC hNR =>
      intro cid sid hm
      obtain ⟨h1, sess, h2⟩ := ih cid sid hm
      refine ⟨?_, ⟨sess, h2⟩⟩
      by_cases hc : cid = newCid
      · subst hc
        rw [hFC] at h1
        exact absurd h1 (by simp)
      · simp [hc, h1]
    | retireCID c =>
      intro cid sid hm
      exact ih cid sid hm
    | migratePeer sid0 newPeer sess0 hSess =>
      intro cid sid hm
      obtain ⟨h1, sess, h2⟩ := ih cid sid hm
      refine ⟨h1, ?_⟩
      by_cases hi : sid = sid0
      · exact ⟨{ sess0 with peer := newPeer }, by simp [hi]⟩
      · exact ⟨sess, by simp [hi, h2]⟩
    | routePacket cid0 sid0 sess0 hNR hOwner hSess =>
      intro cid sid hm
      rcases List.mem_cons.mp hm with he | hm'
      · simp only [Prod.mk.injEq] at he
        obtain ⟨h1, h2⟩ := he
        subst h1
        subst h2
        exact ⟨hOwner, sess0, hSess⟩
      · exact ih cid sid hm'

theorem step_retired (cid : Nat) : ∀ a b : State, Step a b →
    a.retired cid = true →
    b.retired cid = true ∧ ∀ sid, (cid, sid) ∈ b.routed → (cid, sid) ∈ a.routed := by
  intro a b h hr
  cases h with
  | openSession => exact ⟨hr, fun _ hm => hm⟩
  | issueCID => exact ⟨hr, fun _ hm => hm⟩
  | retireCID c =>
    refine ⟨?_, fun _ hm => hm⟩
    by_cases hc : cid = c
    · simp [hc]
    · simp [hc, hr]
  | migratePeer => exact ⟨hr, fun _ hm => hm⟩
  | routePacket c sid0 sess0 hNR hO hS =>
    refine ⟨hr, ?_⟩
    intro sid hm
    rcases List.mem_cons.mp hm with he | hm'
    · simp only [Prod.mk.injEq] at he
      obtain ⟨h1, h2⟩ := he
      subst h1
      subst h2
      rw [hr] at hNR
      exact absurd hNR (by decide)
    · exact hm'

theorem multi_retired (cid : Nat) : ∀ s s' : State, MultiStep s s' →
    s.retired cid = true →
    s'.retired cid = true ∧ ∀ sid, (cid, sid) ∈ s'.routed → (cid, sid) ∈ s.routed := by
  intro s s' h
  induction h with
  | refl s => intro hr; exact ⟨hr, fun _ hm => hm⟩
  | @step a b c hab _ ih =>
    intro hr
    have h1 := step_retired cid a b hab hr
    obtain ⟨h2, h3⟩ := ih h1.1
    exact ⟨h2, fun sid hm => h1.2 sid (h3 sid hm)⟩

end AutoprizeSol

theorem solution : Statement :=
  ⟨AutoprizeSol.inv_routed,
   fun s s' cid _ hm hr => AutoprizeSol.multi_retired cid s s' hm hr⟩
