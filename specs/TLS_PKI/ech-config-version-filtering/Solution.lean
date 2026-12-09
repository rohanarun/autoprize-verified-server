-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #673)

import Spec
open Autoprize

theorem find_some_props (clientSuites : List (Nat × Nat)) (cfgs : List EchConfig) (cfg : EchConfig)
    (h : selectEchConfig clientSuites cfgs = some cfg) :
    cfg ∈ cfgs ∧ (cfg.version == echVersion && supportsAnySuite clientSuites cfg.suites) = true := by
  unfold selectEchConfig at h
  constructor
  · first
      | exact List.mem_of_find?_eq_some h
      | grind
  · first
      | exact List.find?_some h
      | grind

theorem supports_any_exists (clientSuites cfgSuites : List (Nat × Nat))
    (h : supportsAnySuite clientSuites cfgSuites = true) :
    ∃ s ∈ cfgSuites, s ∈ clientSuites := by
  unfold supportsAnySuite at h
  first
    | (rw [List.any_eq_true] at h
       obtain ⟨s, hs1, hs2⟩ := h
       refine ⟨s, hs1, ?_⟩
       first
         | simpa using hs2
         | grind)
    | (simp at h; exact h)
    | grind

theorem solution : Statement := by
  intro clientSuites cfgs cfg h
  obtain ⟨hmem, hp⟩ := find_some_props clientSuites cfgs cfg h
  have hv : cfg.version = echVersion := by
    first
      | (simp only [Bool.and_eq_true, beq_iff_eq] at hp; exact hp.1)
      | grind
  have hs : supportsAnySuite clientSuites cfg.suites = true := by
    first
      | (simp only [Bool.and_eq_true] at hp; exact hp.2)
      | grind
  exact ⟨hmem, hv, supports_any_exists clientSuites cfg.suites hs⟩
