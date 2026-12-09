-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1090)

import Spec

namespace Autoprize

def hasTls : ConnEvent → Bool
  | .tlsFinish => true
  | _ => false

def stepPair (p : StackState × Bool) (e : ConnEvent) : StackState × Bool :=
  (stepStack p.1 e, p.2 || hasTls e)

def StackInv (s : StackState) (seen : Bool) : Prop :=
  (s.tlsVerified = true → s.tcpEstab = true) ∧
  s.unauthHandled = 0 ∧
  (s.tlsVerified = true → seen = true) ∧
  (s.httpHandled > 0 → seen = true)

theorem hasTls_tls : ∀ (e : ConnEvent), hasTls e = true → e = .tlsFinish
  | .tlsFinish, _ => rfl
  | .tcpHandshake, h => by simp [hasTls] at h
  | .httpReq, h => by simp [hasTls] at h
  | .tcpClose, h => by simp [hasTls] at h

theorem hasTls_witness : ∀ (evs : List ConnEvent),
    evs.foldl (fun b e => b || hasTls e) false = true →
    ∃ e, e ∈ evs ∧ e = .tlsFinish
  | [] => by intro h; exact absurd h (by simp)
  | e :: rest => by
      intro h
      simp only [List.foldl_cons] at h
      by_cases hb : hasTls e = true
      · exact ⟨e, List.mem_cons_self .., hasTls_tls e hb⟩
      · have hf : (false || hasTls e) = false := by
          cases hv : hasTls e <;> simp_all
        rw [hf] at h
        obtain ⟨e', hmem, he'⟩ := hasTls_witness rest h
        exact ⟨e', List.mem_cons_of_mem _ hmem, he'⟩

theorem stack_fst : ∀ (evs : List ConnEvent) (s : StackState) (b : Bool),
    (evs.foldl stepPair (s, b)).1 = evs.foldl stepStack s
  | [], s, b => rfl
  | e :: rest, s, b => by
      simp only [List.foldl_cons, stepPair]
      exact stack_fst rest (stepStack s e) (b || hasTls e)

theorem fold_snd : ∀ (evs : List ConnEvent) (p : StackState × Bool),
    (evs.foldl stepPair p).2 = evs.foldl (fun x e => x || hasTls e) p.2
  | [], p => rfl
  | e :: rest, p => by
      simp only [List.foldl_cons, stepPair]
      exact fold_snd rest (stepPair p e)

theorem stack_init :
    StackInv { tcpEstab := false, tlsVerified := false, httpHandled := 0, unauthHandled := 0 } false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [StackInv]

theorem stack_step (p : StackState × Bool) (e : ConnEvent) (h : StackInv p.1 p.2) :
    StackInv (stepPair p e).1 (stepPair p e).2 := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  cases e with
  | tcpHandshake =>
    simp only [stepPair, stepStack, hasTls, Bool.or_false]
    refine ⟨?_, h2, h3, h4⟩
    intro _; rfl
  | tlsFinish =>
    simp only [stepPair, hasTls, Bool.or_true]
    by_cases ht : p.1.tcpEstab = true
    · simp only [stepStack, if_pos ht]
      refine ⟨?_, h2, ?_, ?_⟩
      · intro _; exact ht
      · intro _; rfl
      · intro _; rfl
    · simp only [stepStack, if_neg ht]
      refine ⟨h1, h2, ?_, ?_⟩ <;> (intro _; rfl)
  | httpReq =>
    simp only [stepPair, hasTls, Bool.or_false]
    by_cases hc : (p.1.tcpEstab && p.1.tlsVerified) = true
    · simp only [stepStack, if_pos hc]
      have htv : p.1.tlsVerified = true := by
        have hh := hc
        simp only [Bool.and_eq_true] at hh
        exact hh.2
      refine ⟨h1, h2, ?_, ?_⟩
      · intro _; exact h3 htv
      · intro _; exact h3 htv
    · simp only [stepStack, if_neg hc]
      exact ⟨h1, h2, h3, h4⟩
  | tcpClose =>
    simp only [stepPair, stepStack, hasTls, Bool.or_false]
    refine ⟨?_, h2, ?_, h4⟩
    · intro hc; cases hc
    · intro hc; cases hc

theorem stack_fold : ∀ (evs : List ConnEvent) (p : StackState × Bool),
    StackInv p.1 p.2 → StackInv (evs.foldl stepPair p).1 (evs.foldl stepPair p).2
  | [], p, h => h
  | e :: rest, p, h => stack_fold rest (stepPair p e) (stack_step p e h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro evs
  dsimp only
  have hinv := Autoprize.stack_fold evs
    ({ tcpEstab := false, tlsVerified := false, httpHandled := 0, unauthHandled := 0 }, false)
    (Autoprize.stack_init)
  have hfst := Autoprize.stack_fst evs
    { tcpEstab := false, tlsVerified := false, httpHandled := 0, unauthHandled := 0 } false
  have hsnd := Autoprize.fold_snd evs
    ({ tcpEstab := false, tlsVerified := false, httpHandled := 0, unauthHandled := 0 }, false)
  refine ⟨?_, ?_, ?_⟩
  · rw [Autoprize.runStack, ← hfst]
    exact hinv.1
  · rw [Autoprize.runStack, ← hfst]
    exact hinv.2.1
  · rw [Autoprize.runStack, ← hfst]
    intro hpos
    have hs : (evs.foldl Autoprize.stepPair
        ({ tcpEstab := false, tlsVerified := false, httpHandled := 0, unauthHandled := 0 }, false)).2 = true :=
      hinv.2.2.2 hpos
    rw [hsnd] at hs
    exact Autoprize.hasTls_witness evs hs
