namespace Autoprize

def PHazardPtrRetire9Slot (now delay : Nat) : Nat := (now + delay) % 128

def Statement : Prop :=
  ∀ now delay : Nat, PHazardPtrRetire9Slot now delay < 128

end Autoprize
