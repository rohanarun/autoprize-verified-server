-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #642)

import Spec
open Autoprize

theorem max_le_iff' (a b t : Nat) : Nat.max a b ≤ t ↔ (a ≤ t ∧ b ≤ t) := by
  first
  | exact Nat.max_le
  | omega
  | (simp only [Nat.max_def]; split <;> omega)
  | (unfold Nat.max; split <;> omega)
  | grind

theorem le_min_iff' (a b t : Nat) : t ≤ Nat.min a b ↔ (t ≤ a ∧ t ≤ b) := by
  first
  | exact Nat.le_min
  | omega
  | (simp only [Nat.min_def]; split <;> omega)
  | (unfold Nat.min; split <;> omega)
  | grind

theorem foldl_max_le (t : Nat) : ∀ (ws : List RRSIGWin) (acc : Nat),
    ws.foldl (fun acc x => Nat.max acc x.inception) acc ≤ t ↔
      (acc ≤ t ∧ ∀ x ∈ ws, x.inception ≤ t) := by
  intro ws
  induction ws with
  | nil => intro acc; simp
  | cons x xs ih =>
    intro acc
    simp only [List.foldl_cons]
    rw [ih, max_le_iff']
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨h1, ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact h2
      · exact h3 y hy
    · rintro ⟨h1, h2⟩
      exact ⟨⟨h1, h2 x (by simp)⟩, fun y hy => h2 y (by simp [hy])⟩

theorem le_foldl_min (t : Nat) : ∀ (ws : List RRSIGWin) (acc : Nat),
    t ≤ ws.foldl (fun acc x => Nat.min acc x.expiration) acc ↔
      (t ≤ acc ∧ ∀ x ∈ ws, t ≤ x.expiration) := by
  intro ws
  induction ws with
  | nil => intro acc; simp
  | cons x xs ih =>
    intro acc
    simp only [List.foldl_cons]
    rw [ih, le_min_iff']
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      refine ⟨h1, ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact h2
      · exact h3 y hy
    · rintro ⟨h1, h2⟩
      exact ⟨⟨h1, h2 x (by simp)⟩, fun y hy => h2 y (by simp [hy])⟩

theorem chain_iff (t : Nat) (ws : List RRSIGWin) :
    chainRRSIGValid t ws = true ↔
      ((∀ x ∈ ws, x.inception ≤ t) ∧ (∀ x ∈ ws, t ≤ x.expiration)) := by
  unfold chainRRSIGValid rrsigValid
  simp only [List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · intro h
    exact ⟨fun x hx => (h x hx).1, fun x hx => (h x hx).2⟩
  · intro h x hx
    exact ⟨h.1 x hx, h.2 x hx⟩

theorem solution : Statement := by
  intro w ws t
  rw [chain_iff]
  unfold maxInc minExp
  rw [foldl_max_le, le_foldl_min]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨⟨h1 w (by simp), fun x hx => h1 x (by simp [hx])⟩,
           ⟨h2 w (by simp), fun x hx => h2 x (by simp [hx])⟩⟩
  · rintro ⟨⟨a, b⟩, ⟨c, d⟩⟩
    refine ⟨fun x hx => ?_, fun x hx => ?_⟩
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact a
      · exact b x hx
    · rcases List.mem_cons.mp hx with rfl | hx
      · exact c
      · exact d x hx
