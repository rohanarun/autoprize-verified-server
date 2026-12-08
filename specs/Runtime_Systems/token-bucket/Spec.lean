namespace Autoprize

/-- A token-bucket rate limiter, as used in front of an API server: `tokens` left, refilled at time `last`. -/
structure Bucket where
  tokens : Nat
  last : Nat

/-- A request at time `t`: refill `rate` tokens per elapsed tick (never above `cap`), then admit it if a token is left. -/
def Bucket.request (cap rate : Nat) (b : Bucket) (t : Nat) : Bool × Bucket :=
  let filled := min cap (b.tokens + (t - b.last) * rate)
  if 0 < filled then (true, ⟨filled - 1, t⟩) else (false, ⟨filled, t⟩)

/-- The decision for every request of a stream, in order: (time, admitted?). -/
def decisions (cap rate : Nat) : Bucket → List Nat → List (Nat × Bool)
  | _, [] => []
  | b, t :: ts =>
    let r := b.request cap rate t
    (t, r.1) :: decisions cap rate r.2 ts

/-- The limiter's guarantee: starting from a full bucket at time 0, for any stream of requests in time order and
any window [a, a + w], at most `cap + rate * w` requests in that window are admitted. -/
def Statement : Prop :=
  ∀ (cap rate : Nat) (times : List Nat), times.Pairwise (· ≤ ·) →
    ∀ (a w : Nat),
      ((decisions cap rate ⟨cap, 0⟩ times).filter
          (fun p => p.2 && decide (a ≤ p.1) && decide (p.1 ≤ a + w))).length ≤ cap + rate * w

end Autoprize
