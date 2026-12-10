-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #905)
-- Auto-wired verbatim from specs/Edge_Networking/proxy-token-bucket-rate-limit/Solution.lean (sha256:38a7f597037b60b6)

import CommunityProofs.TokenBucket.Spec

namespace Community.TokenBucket

open Autoprize

def BucketInv (burst rate initTok : Nat) (b : Bucket) : Prop :=
  b.burst = burst ∧ b.rate = rate ∧ b.tokens ≤ burst ∧
    b.admitted + b.tokens ≤ initTok + b.elapsed * rate

theorem bucket_refill_inv (burst rate initTok : Nat) (b : Bucket) (dt : Nat)
    (h : BucketInv burst rate initTok b) :
    BucketInv burst rate initTok
      { b with tokens := min b.burst (b.tokens + dt * b.rate), elapsed := b.elapsed + dt } := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  have hm := Nat.min_le_right b.burst (b.tokens + dt * b.rate)
  have hm2 := Nat.min_le_left b.burst (b.tokens + dt * b.rate)
  have key : (b.elapsed + dt) * rate = b.elapsed * rate + dt * b.rate := by
    rw [h2, Nat.add_mul]
  refine ⟨h1, h2, ?_, ?_⟩
  · show min b.burst (b.tokens + dt * b.rate) ≤ burst
    omega
  · show b.admitted + min b.burst (b.tokens + dt * b.rate) ≤ initTok + (b.elapsed + dt) * rate
    rw [key]
    omega

theorem bucket_take_inv (burst rate initTok : Nat) (b : Bucket) (cost : Nat)
    (hc : cost ≤ b.tokens) (h : BucketInv burst rate initTok b) :
    BucketInv burst rate initTok
      { b with tokens := b.tokens - cost, admitted := b.admitted + cost } := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨h1, h2, ?_, ?_⟩
  · show b.tokens - cost ≤ burst
    omega
  · show b.admitted + cost + (b.tokens - cost) ≤ initTok + b.elapsed * rate
    omega

theorem bucket_step_inv (burst rate initTok : Nat) (b1 b2 : Bucket)
    (hs : BucketStep b1 b2) (h : BucketInv burst rate initTok b1) :
    BucketInv burst rate initTok b2 := by
  cases hs
  · exact bucket_refill_inv burst rate initTok _ _ h
  · exact bucket_take_inv burst rate initTok _ _ (by assumption) h

theorem bucket_reach_inv (burst rate initTok : Nat) (b1 b2 : Bucket)
    (hr : BucketReach b1 b2) :
    BucketInv burst rate initTok b1 → BucketInv burst rate initTok b2 := by
  induction hr with
  | refl b => exact fun h => h
  | step hs _ ih => exact fun h => ih (bucket_step_inv burst rate initTok _ _ hs h)

theorem bucket_init_inv (burst rate initTok : Nat) (hle : initTok ≤ burst) :
    BucketInv burst rate initTok ⟨burst, rate, initTok, 0, 0⟩ := by
  refine ⟨rfl, rfl, hle, ?_⟩
  show 0 + initTok ≤ initTok + 0 * rate
  rw [Nat.zero_mul]
  omega

theorem solution : Statement := by
  intro burst rate initTok b hle hr
  have h := bucket_reach_inv burst rate initTok _ b hr (bucket_init_inv burst rate initTok hle)
  exact ⟨h.2.2.1, h.2.2.2⟩

end Community.TokenBucket
