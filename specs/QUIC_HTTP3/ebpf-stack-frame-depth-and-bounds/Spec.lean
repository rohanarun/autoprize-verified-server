namespace Autoprize

def maxFrameBytes : Nat := 512
def maxCallDepth : Nat := 8

def totalStack : List Nat → Nat
  | [] => 0
  | sz :: rest => sz + totalStack rest

def validStack (frames : List Nat) : Prop :=
  frames.length ≤ maxCallDepth ∧ ∀ sz : Nat, sz ∈ frames → sz ≤ maxFrameBytes

inductive StackStep : List Nat → List Nat → Prop where
  | callSubprog (frames : List Nat) (sz : Nat)
      (hDepth : frames.length < maxCallDepth)
      (hSz : sz ≤ maxFrameBytes) :
      StackStep frames (sz :: frames)
  | retSubprog (sz : Nat) (frames : List Nat) :
      StackStep (sz :: frames) frames

inductive StackReach : List Nat → List Nat → Prop where
  | refl (f : List Nat) : StackReach f f
  | step {f1 f2 f3 : List Nat} : StackStep f1 f2 → StackReach f2 f3 → StackReach f1 f3

def Statement : Prop :=
  ∀ frames : List Nat,
    StackReach [] frames →
    validStack frames ∧ totalStack frames ≤ maxCallDepth * maxFrameBytes

end Autoprize