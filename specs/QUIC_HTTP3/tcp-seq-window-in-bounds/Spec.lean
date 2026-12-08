namespace Autoprize

structure SendWin where
  sndUna : Nat
  sndNxt : Nat
  sndWnd : Nat
  deriving DecidableEq, Repr

inductive WinStep : SendWin → SendWin → Prop where
  | sendData (s : SendWin) (k : Nat) (h : s.sndNxt + k ≤ s.sndUna + s.sndWnd) :
      WinStep s { s with sndNxt := s.sndNxt + k }
  | recvAck (s : SendWin) (a newWnd : Nat)
      (hLo : s.sndUna ≤ a)
      (hHi : a ≤ s.sndNxt)
      (hEdge : s.sndUna + s.sndWnd ≤ a + newWnd) :
      WinStep s { sndUna := a, sndNxt := s.sndNxt, sndWnd := newWnd }

inductive WinReach : SendWin → SendWin → Prop where
  | refl (s : SendWin) : WinReach s s
  | step {s1 s2 s3 : SendWin} : WinStep s1 s2 → WinReach s2 s3 → WinReach s1 s3

def Statement : Prop :=
  ∀ s0 s1 : SendWin,
    s0.sndUna ≤ s0.sndNxt →
    s0.sndNxt ≤ s0.sndUna + s0.sndWnd →
    WinReach s0 s1 →
    s1.sndUna ≤ s1.sndNxt ∧
    s1.sndNxt ≤ s1.sndUna + s1.sndWnd ∧
    s0.sndUna + s0.sndWnd ≤ s1.sndUna + s1.sndWnd

end Autoprize