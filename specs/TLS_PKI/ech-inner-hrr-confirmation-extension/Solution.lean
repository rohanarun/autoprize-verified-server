-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #707)

import Spec
open Autoprize

theorem attach_random (hrr : HrrMsg) (conf : List UInt8) :
    (attachHrrEchConf hrr conf).random = hrr.random := rfl

theorem attach_ext (hrr : HrrMsg) (conf : List UInt8) :
    (attachHrrEchConf hrr conf).echConfExt = some conf := rfl

theorem solution : Statement := by
  intro hrr conf _
  exact ⟨attach_random hrr conf, attach_ext hrr conf⟩
