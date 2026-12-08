namespace Autoprize

structure ChanState where
  cap : Nat
  buffered : Nat
  reserved : Nat
  available : Nat

inductive ChanStep : ChanState → ChanState → Prop
  | reserve (s : ChanState) (h : s.available > 0) :
      ChanStep s ⟨s.cap, s.buffered, s.reserved + 1, s.available - 1⟩
  | sendMsg (s : ChanState) (h : s.reserved > 0) :
      ChanStep s ⟨s.cap, s.buffered + 1, s.reserved - 1, s.available⟩
  | cancelPermit (s : ChanState) (h : s.reserved > 0) :
      ChanStep s ⟨s.cap, s.buffered, s.reserved - 1, s.available + 1⟩
  | recvMsg (s : ChanState) (h : s.buffered > 0) :
      ChanStep s ⟨s.cap, s.buffered - 1, s.reserved, s.available + 1⟩

inductive ChanReach : ChanState → ChanState → Prop
  | refl (s : ChanState) : ChanReach s s
  | step {s1 s2 s3 : ChanState} : ChanReach s1 s2 → ChanStep s2 s3 → ChanReach s1 s3

def Statement : Prop :=
  ∀ (c : Nat) (s : ChanState),
    ChanReach ⟨c, 0, 0, c⟩ s →
    s.cap = c ∧ s.buffered + s.reserved + s.available = c ∧ s.buffered ≤ c

end Autoprize