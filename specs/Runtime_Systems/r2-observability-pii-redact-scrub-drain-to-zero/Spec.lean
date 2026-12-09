namespace Autoprize

def PPiiRedactScrub6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PPiiRedactScrub6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PPiiRedactScrub6Drain n n = 0

end Autoprize
