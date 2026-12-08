-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #20)

import Spec

open Autoprize

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro c₀ c₁ h₀ h₁
    simp only [encodePair, q] at *
    omega
  · intro c₀ c₁ h₀ h₁
    simp only [decodePair, encodePair, q] at *
    have h1 : c₀ % 256 + (c₀ / 256 + c₁ % 16 * 16) % 16 * 256 = c₀ := by omega
    have h2 : (c₀ / 256 + c₁ % 16 * 16) / 16 + c₁ / 16 * 16 = c₁ := by omega
    simp only [h1, h2, h₀, h₁, and_self, ↓reduceIte]
  · intro b₀ b₁ b₂ d₀ d₁ hb₀ hb₁ hb₂ hdec
    dsimp only [decodePair, q] at hdec
    by_cases hlt : b₀ + b₁ % 16 * 256 < 3329 ∧ b₁ / 16 + b₂ * 16 < 3329
    · simp only [hlt, and_self, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at hdec
      rcases hdec with ⟨rfl, rfl⟩
      refine ⟨hlt.1, hlt.2, ?_⟩
      simp only [encodePair, Prod.mk.injEq]
      omega
    · simp only [hlt, ↓reduceIte] at hdec
      contradiction
