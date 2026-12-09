-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1081)

import Spec

namespace Autoprize

end Autoprize

theorem solution : Autoprize.Statement := by
  intro quorum cert tlsSni httpHost vhost h
  by_cases hc : (cert.chainValid && decide (quorum ≤ cert.sctCount) &&
      cert.sanHosts.contains tlsSni && decide (tlsSni = httpHost)) = true
  · have hcv := hc
    simp only [Bool.and_eq_true] at hcv
    obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hcv
    have hsome : Autoprize.routeVhost quorum cert tlsSni httpHost = some httpHost := by
      simp only [Autoprize.routeVhost]
      rw [if_pos hc]
    have hvs : httpHost = vhost := by
      have hh := h
      rw [hsome] at hh
      exact Option.some.inj hh
    subst hvs
    have h2' : quorum ≤ cert.sctCount := of_decide_eq_true h2
    have h4' : tlsSni = httpHost := of_decide_eq_true h4
    have h3' : tlsSni ∈ cert.sanHosts := by simpa using h3
    have h3'' : httpHost ∈ cert.sanHosts := by rw [← h4']; exact h3'
    exact ⟨h1, h2', h3'', h4', rfl⟩
  · have hsome : Autoprize.routeVhost quorum cert tlsSni httpHost = none := by
      simp only [Autoprize.routeVhost]
      rw [if_neg hc]
    rw [hsome] at h
    exact absurd h (by simp)
