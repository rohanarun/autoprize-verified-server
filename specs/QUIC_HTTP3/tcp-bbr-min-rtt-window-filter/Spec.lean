namespace Autoprize

structure RttSample where
  ts : Nat
  rtt : Nat
  deriving DecidableEq, Repr

def isActive (now winLen : Nat) (s : RttSample) : Bool :=
  decide (s.ts ≤ now ∧ now - s.ts ≤ winLen)

def listMinRtt : List RttSample → Option Nat
  | [] => none
  | s :: ss =>
    match listMinRtt ss with
    | none => some s.rtt
    | some m => some (min s.rtt m)

def windowMinRtt (now winLen : Nat) (samples : List RttSample) : Option Nat :=
  listMinRtt (samples.filter (isActive now winLen))

def Statement : Prop :=
  ∀ (now winLen : Nat) (samples : List RttSample),
    (∀ s0 : RttSample, s0 ∈ samples → isActive now winLen s0 = true →
      ∃ m : Nat,
        windowMinRtt now winLen samples = some m ∧
        (∀ s : RttSample, s ∈ samples → isActive now winLen s = true → m ≤ s.rtt) ∧
        (∃ s : RttSample, s ∈ samples ∧ isActive now winLen s = true ∧ s.rtt = m))

end Autoprize