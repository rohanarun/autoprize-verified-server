-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #89)

import Spec

open Autoprize

private theorem persists {s t : State} (st : Step s t) {id f} (found : s.families id = some f) :
    ∃ g, t.families id = some g ∧ g.userId = f.userId ∧ f.curGen ≤ g.curGen := by
  cases st with
  | login fid user fresh =>
    have ne : id ≠ fid := by intro h; subst fid; simp_all
    exact ⟨f,by simpa [ne] using found,rfl,Nat.le_refl _⟩
  | rotateValid g hg _ _ | replayDetected g _ hg _ _ | logout g hg =>
    by_cases eq : id=g.fid
    · subst id; rw [hg] at found; cases found
      simp
    · exact ⟨f,by simpa [eq] using found,rfl,Nat.le_refl _⟩

private theorem revokedStep {s t : State} (st : Step s t) {id f}
    (found : s.families id = some f) (revoked : f.revoked=true) :
    (∃ g, t.families id = some g ∧ g.revoked=true) ∧
    ∀ ev ∈ t.accepted, ev.fid=id → ev ∈ s.accepted := by
  cases st with
  | login fid user fresh =>
    have ne : id ≠ fid := by intro h; subst fid; simp_all
    exact ⟨⟨f,by simpa [ne] using found,revoked⟩,fun _ h _ => h⟩
  | rotateValid g hg active _ =>
    have ne : id ≠ g.fid := by intro he; subst id; rw [hg] at found; cases found; simp_all
    refine ⟨⟨f,by simpa [ne] using found,revoked⟩,?_⟩
    intro ev he idEq
    rcases List.mem_cons.mp he with rfl | old
    · exact (ne idEq.symm).elim
    · exact old
  | replayDetected g _ hg _ _ | logout g hg =>
    refine ⟨?_,fun _ h _ => h⟩
    by_cases eq : id=g.fid
    · subst id; simp
    · exact ⟨f,by simpa [eq] using found,revoked⟩

private def Valid (s : State) := ∀ ev ∈ s.accepted,
  ∃ f, s.families ev.fid = some f ∧ f.userId=ev.userId ∧ ev.gen≤f.curGen

private theorem valid {s} (reach : Reachable s) : Valid s := by
  induction reach with
  | init => simp [Valid,initState]
  | @step s t _ st ih =>
    have retain (ev : AuthEvent) (old : ev ∈ s.accepted) :
        ∃ f, t.families ev.fid = some f ∧ f.userId=ev.userId ∧ ev.gen≤f.curGen := by
      obtain ⟨f,hf,uid,gen⟩ := ih ev old
      obtain ⟨g,hg,same,le⟩ := persists st hf
      exact ⟨g,hg,same.trans uid,Nat.le_trans gen le⟩
    cases st <;> try exact retain
    case rotateValid g hg active issued =>
      intro ev mem
      rcases List.mem_cons.mp mem with rfl | old
      · simp
      · exact retain ev old

theorem solution : Autoprize.Statement := by
  refine ⟨?_,fun _ => valid⟩
  intro s t id f reach multi found revoked
  clear reach
  induction multi generalizing f with
  | refl => exact ⟨f,found,revoked,fun _ h _ => h⟩
  | step st _ ih =>
    obtain ⟨⟨g,hg,rev⟩,before⟩ := revokedStep st found revoked
    obtain ⟨z,hz,rz,after⟩ := ih g hg rev
    exact ⟨z,hz,rz,fun ev h idEq => before ev (after ev h idEq) idEq⟩
