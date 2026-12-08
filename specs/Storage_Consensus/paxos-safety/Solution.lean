-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #57)

import Spec

namespace PaxosProof
open Autoprize

private theorem disjoint_count (n : Nat) (p q : Fin n → Bool)
    (h : ∀ a, p a = true → q a = true → False) :
    countFin n p + countFin n q ≤ n := by
  induction n with
  | zero => simp [countFin]
  | succ n ih =>
    let top : Fin (n + 1) := ⟨n, Nat.lt_succ_self n⟩
    let embed (i : Fin n) : Fin (n + 1) := ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩
    have rest := ih (fun i => p (embed i)) (fun i => q (embed i)) (fun i => h (embed i))
    change countFin n (fun i => p ⟨i.val, _⟩) + countFin n (fun i => q ⟨i.val, _⟩) ≤ n at rest
    change (if p top then 1 else 0) + _ + ((if q top then 1 else 0) + _) ≤ n + 1
    cases hp : p top <;> cases hq : q top <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;>
      first | exact False.elim (h top hp hq) | omega

private theorem meet {n : Nat} {p q : Fin n → Bool} (hp : IsQuorum n p)
    (hq : IsQuorum n q) : ∃ a, p a = true ∧ q a = true := by
  apply Classical.byContradiction
  intro hn
  have hc := disjoint_count n p q (fun a ha hb => hn ⟨a, ha, hb⟩)
  unfold IsQuorum at hp hq
  omega

-- Every smaller ballot is fenced by a majority. Its members have already
-- promised above that ballot, and any votes they cast there agree with v.
private def Fence {n : Nat} (s : State n) (c v : Nat) : Prop :=
  ∃ q, IsQuorum n q ∧ ∀ a, q a = true →
    c < s.maxBal a ∧ ∀ w, (c, w) ∈ s.votes a → w = v

private structure Valid {n : Nat} (s : State n) : Prop where
  sent : ∀ a b v, (b, v) ∈ s.votes a → (b, v) ∈ s.sent2a
  unique : ∀ b v w, (b, v) ∈ s.sent2a → (b, w) ∈ s.sent2a → v = w
  fenced : ∀ b v, (b, v) ∈ s.sent2a → ∀ c, c < b → Fence s c v

private theorem reachable_valid {n : Nat} {s : State n} (hr : Reachable n s) : Valid s := by
  induction hr with
  | init => constructor <;> simp [initState]
  | step _ hs ih =>
    cases hs with
    | phase1b a b hg =>
      refine ⟨ih.sent, ih.unique, ?_⟩
      intro d v hd c hc
      obtain ⟨q,hq,hf⟩ := ih.fenced d v hd c hc
      refine ⟨q,hq,?_⟩
      intro i hi
      obtain ⟨hm,hv⟩ := hf i hi
      refine ⟨?_,hv⟩
      by_cases h : i = a
      · subst i; simpa using (Nat.lt_trans hm hg)
      · simpa [h] using hm
    | phase2a b v q hpos hnew hq hp hs =>
      constructor
      · intro a d w hv
        exact List.mem_cons_of_mem _ (ih.sent a d w hv)
      · intro d w w' h1 h2
        rcases List.mem_cons.mp h1 with he|ho <;> rcases List.mem_cons.mp h2 with he'|ho'
        · cases he; cases he'; rfl
        · cases he; exact False.elim (hnew _ ho')
        · cases he'; exact False.elim (hnew _ ho)
        · exact ih.unique d w w' ho ho'
      · intro d w hd c hc
        rcases List.mem_cons.mp hd with he|ho
        · cases he
          rcases hs with hn | ⟨a,m,ha,hm,hvote,hmax⟩
          · refine ⟨q,hq,?_⟩
            intro i hi
            refine ⟨Nat.lt_of_lt_of_le hc (hp i hi),?_⟩
            intro z hz
            exact False.elim ((Nat.not_le_of_gt hc) (hn i c z hi hz))
          · by_cases hcm : c < m
            · exact ih.fenced m _ (ih.sent a m _ hvote) c hcm
            · refine ⟨q,hq,?_⟩
              intro i hi
              refine ⟨Nat.lt_of_lt_of_le hc (hp i hi),?_⟩
              intro z hz
              have hle := hmax i c z hi hz hc
              have heq : c = m := by omega
              subst c
              exact ih.unique m z _ (ih.sent i m z hz) (ih.sent a m _ hvote)
        · exact ih.fenced d w ho c hc
    | phase2b a b v hsent hle =>
      constructor
      · intro i d w hw
        by_cases hi : i = a
        · subst i
          change (d,w) ∈ (if a = a then _ else _) at hw
          rw [ite_eq_left rfl] at hw
          rcases List.mem_cons.mp hw with he|ho
          · cases he; exact hsent
          · exact ih.sent a d w ho
        · simp only [ite_eq_right hi] at hw
          exact ih.sent i d w hw
      · exact ih.unique
      · intro d w hd c hc
        obtain ⟨q,hq,hf⟩ := ih.fenced d w hd c hc
        refine ⟨q,hq,?_⟩
        intro i hi
        obtain ⟨hm,hv⟩ := hf i hi
        by_cases he : i = a
        · subst i
          refine ⟨by simpa using Nat.lt_of_lt_of_le hm hle, ?_⟩
          intro z hz
          change (c,z) ∈ (if a = a then _ else _) at hz
          rw [ite_eq_left rfl] at hz
          rcases List.mem_cons.mp hz with hpair|hold
          · cases hpair; omega
          · exact hv z hold
        · simpa [he] using And.intro hm hv

private theorem compareChosen {n : Nat} {s : State n} (h : Valid s)
    {p q : Fin n → Bool} {b d v w : Nat} (hp : IsQuorum n p) (hq : IsQuorum n q)
    (hv : ∀ a, p a = true → (b,v) ∈ s.votes a)
    (hw : ∀ a, q a = true → (d,w) ∈ s.votes a) (hle : b ≤ d) : v = w := by
  obtain ⟨a,ha,ha'⟩ := meet hp hq
  have hsent := h.sent a d w (hw a ha')
  by_cases he : b = d
  · subst d; exact h.unique b v w (h.sent a b v (hv a ha)) hsent
  · obtain ⟨r,hr,hf⟩ := h.fenced d w hsent b (by omega)
    obtain ⟨i,hip,hir⟩ := meet hp hr
    exact (hf i hir).2 v (hv i hip)

theorem result : Statement := by
  intro n s hr v w ⟨b,p,hp,hv⟩ ⟨d,q,hq,hw⟩
  have h := reachable_valid hr
  rcases Nat.le_total b d with hbd | hdb
  · exact compareChosen h hp hq hv hw hbd
  · exact (compareChosen h hq hp hw hv hdb).symm

end PaxosProof

theorem solution : Autoprize.Statement := PaxosProof.result
