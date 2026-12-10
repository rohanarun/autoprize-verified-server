-- Auto-wired verbatim from specs/Edge_Networking/proxy-token-bucket-rate-limit/Spec.lean (sha256:d4e925eccaf60b8c)
namespace Community.TokenBucket

namespace Autoprize

structure Bucket where
  burst : Nat
  rate : Nat
  tokens : Nat
  elapsed : Nat
  admitted : Nat
  deriving DecidableEq, Repr

inductive BucketStep : Bucket → Bucket → Prop where
  | refill (b : Bucket) (dt : Nat) :
      BucketStep b {
        b with
        tokens := min b.burst (b.tokens + dt * b.rate)
        elapsed := b.elapsed + dt
      }
  | admit (b : Bucket) (cost : Nat) (h : cost ≤ b.tokens) :
      BucketStep b {
        b with
        tokens := b.tokens - cost
        admitted := b.admitted + cost
      }

inductive BucketReach : Bucket → Bucket → Prop where
  | refl (b : Bucket) : BucketReach b b
  | step {b1 b2 b3 : Bucket} : BucketStep b1 b2 → BucketReach b2 b3 → BucketReach b1 b3

def Statement : Prop :=
  ∀ (burst rate initTok : Nat) (b : Bucket),
    initTok ≤ burst →
    BucketReach { burst := burst, rate := rate, tokens := initTok, elapsed := 0, admitted := 0 } b →
    b.tokens ≤ burst ∧ b.admitted + b.tokens ≤ initTok + b.elapsed * rate

end Autoprize

end Community.TokenBucket
