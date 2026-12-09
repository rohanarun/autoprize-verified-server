namespace Autoprize

def PEbrGracePeriod9Slot (now delay : Nat) : Nat := (now + delay) % 64

def Statement : Prop :=
  ∀ now delay : Nat, PEbrGracePeriod9Slot now delay < 64

end Autoprize
