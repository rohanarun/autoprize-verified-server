-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1931)

import Spec
open Autoprize

theorem combine_div (c p : Nat) (hp : p < 3329) :
    PSecp256r1Mlkem7686Combine c p / 3329 = c := by
  unfold PSecp256r1Mlkem7686Combine
  first
    | omega
    | (rw [Nat.mul_comm, Nat.mul_add_div (by decide : 0 < 3329), Nat.div_eq_of_lt hp]; rfl)
    | grind

theorem combine_mod (c p : Nat) (hp : p < 3329) :
    PSecp256r1Mlkem7686Combine c p % 3329 = p := by
  unfold PSecp256r1Mlkem7686Combine
  first
    | omega
    | (rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hp])
    | grind

theorem combine_inj_classic (c1 c2 p1 p2 : Nat) (hp1 : p1 < 3329) (hp2 : p2 < 3329)
    (h : PSecp256r1Mlkem7686Combine c1 p1 = PSecp256r1Mlkem7686Combine c2 p2) :
    c1 = c2 := by
  rw [← combine_div c1 p1 hp1, ← combine_div c2 p2 hp2, h]

theorem combine_inj_pq (c1 c2 p1 p2 : Nat) (hp1 : p1 < 3329) (hp2 : p2 < 3329)
    (h : PSecp256r1Mlkem7686Combine c1 p1 = PSecp256r1Mlkem7686Combine c2 p2) :
    p1 = p2 := by
  rw [← combine_mod c1 p1 hp1, ← combine_mod c2 p2 hp2, h]

theorem solution : Statement := by
  intro c1 c2 p1 p2 hp1 hp2 h
  exact ⟨combine_inj_classic c1 c2 p1 p2 hp1 hp2 h, combine_inj_pq c1 c2 p1 p2 hp1 hp2 h⟩
