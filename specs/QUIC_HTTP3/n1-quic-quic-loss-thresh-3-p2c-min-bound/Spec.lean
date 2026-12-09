namespace Autoprize

def PQuicLossThresh37Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicLossThresh37Pick l1 l2 ≤ l1 ∧ PQuicLossThresh37Pick l1 l2 ≤ l2 ∧
    (PQuicLossThresh37Pick l1 l2 = l1 ∨ PQuicLossThresh37Pick l1 l2 = l2)

end Autoprize
