-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #338)

import Spec

namespace Autoprize

theorem bool_or_false {a b : Bool} (h : (a || b) = false) : a = false := by
  cases a with
  | false => rfl
  | true => simp at h

theorem aux_spec (fs : List H2Field) :
    ∀ (seenReg : Bool) (seenPseudo : List Nat), seenPseudo.Nodup →
      validBlockAux seenReg seenPseudo fs = true →
      ∃ (ps rs : List Nat), fs = ps.map H2Field.pseudo ++ rs.map H2Field.regular ∧
        ps.Nodup ∧ (∀ x ∈ ps, x ∉ seenPseudo) ∧ (seenReg = true → ps = []) := by
  induction fs with
  | nil =>
      intro sr sp _ _
      exact ⟨[], [], rfl, List.nodup_nil, (by simp), (by intro _; rfl)⟩
  | cons f rest ih =>
      intro sr sp hsp h
      cases f with
      | pseudo t =>
          simp only [validBlockAux] at h
          by_cases hc : (sr || sp.contains t) = true
          · rw [if_pos hc] at h
            cases h
          · rw [if_neg hc] at h
            have hb : (sr || sp.contains t) = false := by
              cases hh : (sr || sp.contains t) with
              | false => rfl
              | true => exact absurd hh hc
            have hsr : sr = false := bool_or_false hb
            have htsp : t ∉ sp := by
              intro hmem
              have hcont : sp.contains t = true := List.contains_iff_mem.mpr hmem
              have hh : (sr || sp.contains t) = true := by rw [hcont]; simp
              exact hc hh
            obtain ⟨ps, rs, heq, hnd, hdis, hreg⟩ :=
              ih false (t :: sp) (List.nodup_cons.mpr ⟨htsp, hsp⟩) h
            refine ⟨t :: ps, rs, ?_, ?_, ?_, ?_⟩
            · simp [heq]
            · refine List.nodup_cons.mpr ⟨?_, hnd⟩
              intro hmem
              exact (hdis t hmem) (by simp)
            · intro x hx
              rcases List.mem_cons.mp hx with rfl | hx
              · exact htsp
              · exact fun hmem => (hdis x hx) (List.mem_cons_of_mem t hmem)
            · intro heq'
              rw [hsr] at heq'
              cases heq'
      | regular n =>
          simp only [validBlockAux] at h
          obtain ⟨ps, rs, heq, hnd, hdis, hreg⟩ := ih true sp hsp h
          have hps : ps = [] := hreg rfl
          refine ⟨[], n :: rs, ?_, List.nodup_nil, (by simp), (by intro _; rfl)⟩
          simp [heq, hps]

end Autoprize

theorem solution : Autoprize.Statement := by
  intro fs h
  obtain ⟨ps, rs, heq, hnd, _, _⟩ :=
    Autoprize.aux_spec fs false [] List.nodup_nil (by simpa [Autoprize.validH2Block] using h)
  exact ⟨ps, rs, heq, hnd⟩
