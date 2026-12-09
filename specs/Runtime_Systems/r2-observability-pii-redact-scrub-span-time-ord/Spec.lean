namespace Autoprize

def PPiiRedactScrub8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PPiiRedactScrub8Finish s e ∧ PPiiRedactScrub8Finish s e - s + s = PPiiRedactScrub8Finish s e

end Autoprize
