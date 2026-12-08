-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #18)

import Spec

open Autoprize

theorem solution : Autoprize.Statement := by
  intro edges p target htopo hvalid hhead hlast hne_gut hne_pv
  match p with
  | [] =>
    simp at hhead
  | [u] =>
    simp at hhead hlast
    exact absurd (hlast.symm.trans hhead) hne_gut
  | [u, v] =>
    simp at hhead hlast
    subst hhead; subst hlast
    have hv : v = portalVein := htopo.1 ⟨gut, v⟩ hvalid.1 rfl
    exact absurd hv hne_pv
  | u :: v :: w :: rest =>
    simp at hhead
    subst hhead
    have hv : v = portalVein := htopo.1 ⟨gut, v⟩ hvalid.1 rfl
    subst hv
    have hw : w = liver := htopo.2 ⟨portalVein, w⟩ hvalid.2.1 rfl
    subst hw
    simp
