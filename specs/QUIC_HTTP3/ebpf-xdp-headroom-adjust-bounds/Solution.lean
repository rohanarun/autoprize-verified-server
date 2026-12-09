-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #798)

import Spec
open Autoprize

namespace Autoprize

theorem step_conserve (f g : XdpFrame) (h : AdjustStep f g) :
    g.headroom + g.pktLen = f.headroom + f.pktLen := by
  cases h with
  | prependHeader k hk =>
    first
      | (show f.headroom - k + (f.pktLen + k) = f.headroom + f.pktLen; omega)
      | (simp only []; omega)
      | (simp; omega)
  | stripHeader k hk =>
    first
      | (show f.headroom + k + (f.pktLen - k) = f.headroom + f.pktLen; omega)
      | (simp only []; omega)
      | (simp; omega)

theorem reach_conserve (f0 f1 : XdpFrame) (h : AdjustReach f0 f1) :
    f1.headroom + f1.pktLen = f0.headroom + f0.pktLen := by
  induction h with
  | refl f => rfl
  | step hs _ ih =>
    rw [ih]
    exact step_conserve _ _ hs

end Autoprize

theorem solution : Statement := by
  intro f0 f1 h
  exact Autoprize.reach_conserve f0 f1 h
