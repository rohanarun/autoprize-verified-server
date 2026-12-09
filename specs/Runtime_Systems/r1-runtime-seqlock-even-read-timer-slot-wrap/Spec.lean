namespace Autoprize

def PSeqlockEvenRead9Slot (now delay : Nat) : Nat := (now + delay) % 1024

def Statement : Prop :=
  ∀ now delay : Nat, PSeqlockEvenRead9Slot now delay < 1024

end Autoprize
