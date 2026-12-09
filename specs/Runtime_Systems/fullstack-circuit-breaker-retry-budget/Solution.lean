-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1064)

import Spec

namespace Autoprize

theorem cb_step (ft mr : Nat) (s : CbState) (ev : CbEvent)
    (h1 : s.failThresh = ft) (h2 : s.maxRetries = mr)
    (h3 : s.retriesUsed ≤ mr) (h4 : s.callsWhileOpen = 0) :
    (stepCb s ev).retriesUsed ≤ mr ∧ (stepCb s ev).callsWhileOpen = 0 := by
  cases ev with
  | primaryCall ok =>
      simp only [stepCb]
      split
      · exact ⟨h3, h4⟩
      · split
        · exact ⟨h3, h4⟩
        · exact ⟨h3, h4⟩
  | retryCall ok =>
      simp only [stepCb]
      split
      · exact ⟨h3, h4⟩
      · rename_i hguard
        have hlt : s.retriesUsed < s.maxRetries := by
          cases hi : s.isOpen <;> simp_all
        split
        · refine ⟨?_, ?_⟩
          · show s.retriesUsed + 1 ≤ mr
            omega
          · exact h4
        · refine ⟨?_, ?_⟩
          · show s.retriesUsed + 1 ≤ mr
            omega
          · exact h4
  | resetBreaker =>
      simp only [stepCb]
      refine ⟨?_, ?_⟩
      · show s.retriesUsed ≤ mr
        exact h3
      · show s.callsWhileOpen = 0
        exact h4

theorem cb_fold (ft mr : Nat) :
    ∀ (evs : List CbEvent) (s : CbState),
      s.failThresh = ft → s.maxRetries = mr →
      s.retriesUsed ≤ mr → s.callsWhileOpen = 0 →
      (evs.foldl stepCb s).retriesUsed ≤ mr ∧ (evs.foldl stepCb s).callsWhileOpen = 0
  | [], s, h1, h2, h3, h4 => by
      simp only [List.foldl_nil]
      exact ⟨h3, h4⟩
  | ev :: evs, s, h1, h2, h3, h4 => by
      rw [List.foldl_cons]
      obtain ⟨k1, k2⟩ := cb_step ft mr s ev h1 h2 h3 h4
      have k0t : (stepCb s ev).failThresh = ft := by
        cases ev with
        | primaryCall ok =>
            simp only [stepCb]
            split
            · exact h1
            · split
              · exact h1
              · show s.failThresh = ft
                exact h1
        | retryCall ok =>
            simp only [stepCb]
            split
            · exact h1
            · split
              · exact h1
              · show s.failThresh = ft
                exact h1
        | resetBreaker =>
            simp only [stepCb]
            show s.failThresh = ft
            exact h1
      have k0r : (stepCb s ev).maxRetries = mr := by
        cases ev with
        | primaryCall ok =>
            simp only [stepCb]
            split
            · exact h2
            · split
              · exact h2
              · show s.maxRetries = mr
                exact h2
        | retryCall ok =>
            simp only [stepCb]
            split
            · exact h2
            · split
              · exact h2
              · show s.maxRetries = mr
                exact h2
        | resetBreaker =>
            simp only [stepCb]
            show s.maxRetries = mr
            exact h2
      exact cb_fold ft mr evs (stepCb s ev) k0t k0r k1 k2

end Autoprize

theorem solution : Autoprize.Statement := by
  intro ft mr evs
  dsimp only
  exact Autoprize.cb_fold ft mr evs _ rfl rfl (by simp) rfl
