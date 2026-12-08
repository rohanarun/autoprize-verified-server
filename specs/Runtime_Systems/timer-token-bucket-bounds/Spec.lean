namespace Autoprize

structure TokenBucket where
  cap : Nat
  tokens : Nat

inductive BucketStep : TokenBucket → TokenBucket → Prop
  | refill (s : TokenBucket) (added : Nat) :
      BucketStep s ⟨s.cap, Nat.min s.cap (s.tokens + added)⟩
  | consume (s : TokenBucket) (k : Nat) (h : k ≤ s.tokens) :
      BucketStep s ⟨s.cap, s.tokens - k⟩

inductive BucketReach : TokenBucket → TokenBucket → Prop
  | refl (s : TokenBucket) : BucketReach s s
  | step {s1 s2 s3 : TokenBucket} : BucketReach s1 s2 → BucketStep s2 s3 → BucketReach s1 s3

def Statement : Prop :=
  ∀ (cap init : Nat) (s : TokenBucket),
    init ≤ cap →
    BucketReach ⟨cap, init⟩ s →
    s.cap = cap ∧ s.tokens ≤ cap

end Autoprize