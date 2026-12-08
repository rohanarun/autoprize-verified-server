namespace Autoprize

structure WatermarkRing where
  cap : Nat
  hi : Nat
  lo : Nat
  len : Nat
  paused : Bool

inductive WMStep : WatermarkRing → WatermarkRing → Prop
  | push (s : WatermarkRing) (hGo : s.paused = false) (hLt : s.len < s.hi) :
      WMStep s ⟨s.cap, s.hi, s.lo, s.len + 1, decide (s.len + 1 ≥ s.hi)⟩
  | pop (s : WatermarkRing) (hPos : s.len > 0) :
      WMStep s ⟨s.cap, s.hi, s.lo, s.len - 1,
        if s.paused then decide (s.len - 1 > s.lo) else false⟩

inductive WMReach : WatermarkRing → WatermarkRing → Prop
  | refl (s : WatermarkRing) : WMReach s s
  | step {s1 s2 s3 : WatermarkRing} : WMReach s1 s2 → WMStep s2 s3 → WMReach s1 s3

def Statement : Prop :=
  ∀ (cap hi lo : Nat) (s : WatermarkRing),
    lo ≤ hi →
    hi ≤ cap →
    hi > 0 →
    WMReach ⟨cap, hi, lo, 0, false⟩ s →
    s.len ≤ s.hi ∧ s.hi ≤ s.cap ∧ (s.paused = false → s.len < s.hi)

end Autoprize