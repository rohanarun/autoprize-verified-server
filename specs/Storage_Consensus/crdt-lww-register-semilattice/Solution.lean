-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1048)

import Spec

namespace Autoprize

def KeyLt (a b : LWWReg) : Prop := a.ts < b.ts ∨ (a.ts = b.ts ∧ a.rid < b.rid)
def KeyGe (a b : LWWReg) : Prop := b.ts < a.ts ∨ (b.ts = a.ts ∧ b.rid ≤ a.rid)

theorem lwwLt_iff (a b : LWWReg) : lwwLt a b = true ↔ KeyLt a b := by
  constructor
  · intro h
    simp only [lwwLt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
    exact h
  · intro h
    have h' : a.ts < b.ts ∨ (a.ts = b.ts ∧ a.rid < b.rid) := h
    simp only [lwwLt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    exact h'

theorem lwwLt_true_le (a b : LWWReg) (h : lwwLt a b = true) : a.ts ≤ b.ts := by
  rw [lwwLt_iff] at h
  rcases h with h | ⟨h, -⟩
  · exact Nat.le_of_lt h
  · exact Nat.le_of_eq h

theorem lwwLt_true_rid (a b : LWWReg) (h : lwwLt a b = true) (hts : a.ts = b.ts) :
    a.rid < b.rid := by
  rw [lwwLt_iff] at h
  rcases h with h | ⟨-, h⟩
  · exact absurd hts (Nat.ne_of_lt h)
  · exact h

theorem not_both (a b : LWWReg) (h1 : lwwLt a b = true) (h2 : lwwLt b a = true) : False := by
  have p := lwwLt_true_le a b h1
  have q := lwwLt_true_le b a h2
  have he : a.ts = b.ts := Nat.le_antisymm p q
  exact absurd (lwwLt_true_rid a b h1 he) (Nat.lt_asymm (lwwLt_true_rid b a h2 he.symm))

theorem keyLt_trans (a b c : LWWReg) (h1 : KeyLt a b) (h2 : KeyLt b c) : KeyLt a c := by
  rcases h1 with h1 | ⟨hab, habr⟩
  · rcases h2 with h2 | ⟨hbc, -⟩
    · exact Or.inl (Nat.lt_trans h1 h2)
    · exact Or.inl (by rw [← hbc]; exact h1)
  · rcases h2 with h2 | ⟨hbc, hbcr⟩
    · exact Or.inl (by rw [hab]; exact h2)
    · exact Or.inr ⟨by rw [hab, hbc], Nat.lt_trans habr hbcr⟩

theorem keyGe_trans (a b c : LWWReg) (h1 : KeyGe a b) (h2 : KeyGe b c) : KeyGe a c := by
  rcases h1 with h1 | ⟨hab, habr⟩
  · rcases h2 with h2 | ⟨hbc, -⟩
    · exact Or.inl (Nat.lt_trans h2 h1)
    · exact Or.inl (by rw [hbc]; exact h1)
  · rcases h2 with h2 | ⟨hbc, hbcr⟩
    · exact Or.inl (by rw [← hab]; exact h2)
    · exact Or.inr ⟨by rw [hbc, hab], Nat.le_trans hbcr habr⟩

theorem keyGe_antisym (a b : LWWReg) (h1 : KeyGe a b) (h2 : KeyGe b a) :
    a.ts = b.ts ∧ a.rid = b.rid := by
  rcases h1 with h1 | ⟨hab, habr⟩
  · rcases h2 with h2 | ⟨hba, -⟩
    · exact absurd h1 (Nat.lt_asymm h2)
    · rw [hba] at h1; exact absurd h1 (Nat.lt_irrefl _)
  · rcases h2 with h2 | ⟨-, hbar⟩
    · rw [hab] at h2; exact absurd h2 (Nat.lt_irrefl _)
    · exact ⟨hab.symm, Nat.le_antisymm hbar habr⟩

theorem not_keyLt (a b : LWWReg) (h : ¬ KeyLt a b) : KeyGe a b := by
  rcases Nat.lt_trichotomy b.ts a.ts with hlt | heq | hgt
  · exact Or.inl hlt
  · refine Or.inr ⟨heq, ?_⟩
    exact Nat.le_of_not_lt (fun hh => h (Or.inr ⟨heq.symm, hh⟩))
  · exact absurd hgt (fun hh => h (Or.inl hh))

theorem lwwLt_false (a b : LWWReg) (h : lwwLt a b = false) : KeyGe a b := by
  apply not_keyLt
  intro hc
  rw [← lwwLt_iff] at hc
  rw [hc] at h
  exact absurd h (by decide)

theorem reg_ext (a b : LWWReg) (h1 : a.ts = b.ts) (h2 : a.rid = b.rid) (h3 : a.val = b.val) :
    a = b := by
  cases a
  cases b
  simp_all

theorem merge_left (a b : LWWReg) (h : lwwLt a b = false) : mergeLWW a b = a := by
  have hnot : ¬ (lwwLt a b = true) := by
    intro hc
    rw [hc] at h
    exact absurd h (by decide)
  rw [mergeLWW, if_neg hnot]

theorem merge_right (a b : LWWReg) (h : lwwLt a b = true) : mergeLWW a b = b := by
  rw [mergeLWW, if_pos h]

theorem lwwLt_self (a : LWWReg) : lwwLt a a = false := by
  cases hh : lwwLt a a
  · rfl
  · exfalso
    rw [lwwLt_iff] at hh
    rcases hh with h | ⟨-, h⟩
    · exact absurd h (Nat.lt_irrefl _)
    · exact absurd h (Nat.lt_irrefl _)

theorem merge_idem (a : LWWReg) : mergeLWW a a = a :=
  merge_left a a (lwwLt_self a)

theorem merge_comm (a b : LWWReg) (h : ConsistentVal a b) : mergeLWW a b = mergeLWW b a := by
  by_cases hab : lwwLt a b = true
  · rw [merge_right a b hab]
    have hbaf : lwwLt b a = false := by
      cases hh : lwwLt b a
      · rfl
      · exact absurd (not_both a b hab hh) (fun x => x)
    rw [merge_left b a hbaf]
  · have habf : lwwLt a b = false := by
      cases hh : lwwLt a b
      · rfl
      · exact absurd hh hab
    rw [merge_left a b habf]
    by_cases hba : lwwLt b a = true
    · rw [merge_right b a hba]
    · have hbaf : lwwLt b a = false := by
        cases hh : lwwLt b a
        · rfl
        · exact absurd hh hba
      rw [merge_left b a hbaf]
      have hk := keyGe_antisym a b (lwwLt_false a b habf) (lwwLt_false b a hbaf)
      exact reg_ext a b hk.1 hk.2 (h hk.1 hk.2)

end Autoprize

theorem solution : Autoprize.Statement := by
  refine ⟨Autoprize.merge_idem, ?_, ?_⟩
  · intro a b h
    exact Autoprize.merge_comm a b h
  · intro a b c hab hbc hac
    by_cases h1 : Autoprize.lwwLt a b = true
    · by_cases h2 : Autoprize.lwwLt b c = true
      · have hac2 : Autoprize.lwwLt a c = true := by
          rw [Autoprize.lwwLt_iff]
          exact Autoprize.keyLt_trans a b c (by rw [← Autoprize.lwwLt_iff]; exact h1)
            (by rw [← Autoprize.lwwLt_iff]; exact h2)
        rw [Autoprize.merge_right a b h1, Autoprize.merge_right b c h2,
          Autoprize.merge_right a c hac2]
      · have h2f : Autoprize.lwwLt b c = false := by
          cases hh : Autoprize.lwwLt b c
          · rfl
          · exact absurd hh h2
        rw [Autoprize.merge_right a b h1, Autoprize.merge_left b c h2f,
          Autoprize.merge_right a b h1]
    · have h1f : Autoprize.lwwLt a b = false := by
        cases hh : Autoprize.lwwLt a b
        · rfl
        · exact absurd hh h1
      by_cases h2 : Autoprize.lwwLt b c = true
      · rw [Autoprize.merge_left a b h1f, Autoprize.merge_right b c h2]
      · have h2f : Autoprize.lwwLt b c = false := by
          cases hh : Autoprize.lwwLt b c
          · rfl
          · exact absurd hh h2
        have hle : Autoprize.KeyGe a c :=
          Autoprize.keyGe_trans a b c (Autoprize.lwwLt_false a b h1f)
            (Autoprize.lwwLt_false b c h2f)
        have hnot : Autoprize.lwwLt a c = false := by
          cases hh : Autoprize.lwwLt a c
          · rfl
          · exfalso
            rw [Autoprize.lwwLt_iff] at hh
            rcases hle with h3 | ⟨h3, h4⟩
            · rcases hh with h5 | ⟨h5, -⟩
              · exact absurd h5 (Nat.lt_asymm h3)
              · rw [h5] at h3; exact absurd h3 (Nat.lt_irrefl _)
            · rcases hh with h5 | ⟨h5, h6⟩
              · rw [h3] at h5; exact absurd h5 (Nat.lt_irrefl _)
              · exact absurd h6 (Nat.not_lt_of_le h4)
        rw [Autoprize.merge_left a b h1f, Autoprize.merge_left b c h2f,
          Autoprize.merge_left a c hnot, Autoprize.merge_left a b h1f]
