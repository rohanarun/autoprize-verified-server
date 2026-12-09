namespace Autoprize

def PEbpfRingbufResv9Slot (now delay : Nat) : Nat := (now + delay) % 4096

def Statement : Prop :=
  ∀ now delay : Nat, PEbpfRingbufResv9Slot now delay < 4096

end Autoprize
