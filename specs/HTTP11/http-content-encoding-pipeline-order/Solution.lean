-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #530)

import Spec
open Autoprize

/-! Proof for autoprize challenge `http-content-encoding-pipeline-order`.
  `decode_append`: decoding with `l1 ++ l2` is decoding with `l1`, then with `l2`.
  Main lemma by induction on `cs` (generalizing the body): `(c :: cs).reverse = cs.reverse ++ [c]`,
  so the inner layers are undone first (IH) and `c.dec` undoes `c.enc` last. -/

theorem decode_append (l1 l2 : List Codec) (x : List Nat) :
    decodePipeline (l1 ++ l2) x = decodePipeline l2 (decodePipeline l1 x) := by
  induction l1 generalizing x with
  | nil => rfl
  | cons c cs ih => exact ih (c.dec x)

theorem roundtrip (cs : List Codec) (h : ∀ c ∈ cs, ∀ bs, c.dec (c.enc bs) = bs) (body : List Nat) :
    decodePipeline cs.reverse (encodePipeline cs body) = body := by
  induction cs generalizing body with
  | nil => rfl
  | cons c cs ih =>
    rw [List.reverse_cons, decode_append]
    have hc : ∀ bs, c.dec (c.enc bs) = bs := h c (List.Mem.head _)
    have hcs : ∀ c' ∈ cs, ∀ bs, c'.dec (c'.enc bs) = bs := fun c' hm => h c' (List.Mem.tail _ hm)
    show decodePipeline [c] (decodePipeline cs.reverse (encodePipeline cs (c.enc body))) = body
    rw [ih hcs (c.enc body)]
    exact hc body

theorem solution : Statement := fun cs h body => roundtrip cs h body
