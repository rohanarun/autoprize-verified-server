-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #970)

import Spec

namespace Autoprize

theorem crl_visited_reject (f : Nat → Option Nat) (ta : Nat → Bool) (fuel s : Nat) (vis : List Nat)
    (hta : ta s = false) (hvis : vis.contains s = true) :
    verifyCRLSigner f ta (fuel + 1) vis s = false := by
  have hmem : s ∈ vis := List.contains_iff_mem.mp hvis
  simp [verifyCRLSigner, hta, hmem]

theorem crl_self_loop_reject (f : Nat → Option Nat) (ta : Nat → Bool) (fuel s : Nat) (vis : List Nat)
    (hta : ta s = false) (hf : f s = some s) :
    verifyCRLSigner f ta (fuel + 2) vis s = false := by
  simp [verifyCRLSigner, hta, hf]

end Autoprize

theorem solution : Autoprize.Statement := by
  constructor
  · intro f ta fuel s vis hta hvis
    exact Autoprize.crl_visited_reject f ta fuel s vis hta hvis
  · intro f ta fuel s vis hta hf
    exact Autoprize.crl_self_loop_reject f ta fuel s vis hta hf
