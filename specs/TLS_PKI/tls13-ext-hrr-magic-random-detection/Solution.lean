-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #640)

import Spec
open Autoprize

theorem hrr_length : hrrMagic.length = 32 := by
  rfl

theorem hrr_classified : classifyServerHello hrrMagic = .helloRetryRequest := by
  simp [classifyServerHello]

theorem hrr_no_downgrade : hrrMagic.drop 24 ≠ tls12DowngradeSuffix := by
  first
  | decide
  | (intro h; simp [hrrMagic, tls12DowngradeSuffix] at h)
  | (intro h
     have h2 := congrArg List.head? h
     simp [hrrMagic, tls12DowngradeSuffix] at h2)

theorem serverHello_not_hrr (r : List UInt8)
    (h : classifyServerHello r = .serverHello) : r ≠ hrrMagic := by
  intro heq
  subst heq
  simp [classifyServerHello] at h

theorem solution : Statement :=
  ⟨hrr_length, hrr_classified, hrr_no_downgrade, serverHello_not_hrr⟩
