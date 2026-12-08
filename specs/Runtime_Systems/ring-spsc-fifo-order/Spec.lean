namespace Autoprize

structure FifoRing where
  cap : Nat
  buf : List Nat
  enqCount : Nat
  deqCount : Nat

inductive FifoStep : FifoRing → FifoRing → Prop
  | enq (s : FifoRing) (v : Nat) (hCap : s.buf.length < s.cap) :
      FifoStep s ⟨s.cap, s.buf ++ [v], s.enqCount + 1, s.deqCount⟩
  | deq (cap enq deq : Nat) (v : Nat) (rest : List Nat) :
      FifoStep ⟨cap, v :: rest, enq, deq⟩ ⟨cap, rest, enq, deq + 1⟩

inductive FifoReach : FifoRing → FifoRing → Prop
  | refl (s : FifoRing) : FifoReach s s
  | step {s1 s2 s3 : FifoRing} : FifoReach s1 s2 → FifoStep s2 s3 → FifoReach s1 s3

def Statement : Prop :=
  ∀ (cap : Nat) (s : FifoRing),
    FifoReach ⟨cap, [], 0, 0⟩ s →
    s.cap = cap ∧ s.buf.length ≤ cap ∧ s.enqCount = s.deqCount + s.buf.length

end Autoprize