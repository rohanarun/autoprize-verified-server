-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1132)

import Spec
open Autoprize

theorem step_inv (q : SettingsQueue) (op : SettingsOp) (h1 : q.pending.length + q.acked = q.sent)
    (h2 : q.acked ≤ q.sent) :
    (stepSettings q op).pending.length + (stepSettings q op).acked = (stepSettings q op).sent ∧
    (stepSettings q op).acked ≤ (stepSettings q op).sent := by
  rcases q with ⟨pending, sent, acked⟩
  cases op with
  | send v =>
    simp only [stepSettings, List.length_append, List.length_cons, List.length_nil] at h1 ⊢
    omega
  | ack =>
    cases pending with
    | nil => exact ⟨h1, h2⟩
    | cons x rest =>
      simp only [stepSettings, List.length_cons] at h1 ⊢
      omega

theorem inv : ∀ (ops : List SettingsOp) (q : SettingsQueue), q.pending.length + q.acked = q.sent →
    q.acked ≤ q.sent →
    (ops.foldl stepSettings q).pending.length + (ops.foldl stepSettings q).acked = (ops.foldl stepSettings q).sent ∧
    (ops.foldl stepSettings q).acked ≤ (ops.foldl stepSettings q).sent := by
  intro ops
  induction ops with
  | nil => intro q h1 h2; exact ⟨h1, h2⟩
  | cons op ops ih =>
    intro q h1 h2
    simp only [List.foldl_cons]
    have ⟨a, b⟩ := step_inv q op h1 h2
    exact ih _ a b

theorem solution : Autoprize.Statement := by
  intro ops
  exact inv ops _ rfl (Nat.le_refl _)
