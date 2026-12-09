namespace Autoprize

def PEbpfStack512b9Slot (now delay : Nat) : Nat := (now + delay) % 512

def Statement : Prop :=
  ∀ now delay : Nat, PEbpfStack512b9Slot now delay < 512

end Autoprize
