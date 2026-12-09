namespace Autoprize

def PEbpfEthIpParse9Slot (now delay : Nat) : Nat := (now + delay) % 1500

def Statement : Prop :=
  ∀ now delay : Nat, PEbpfEthIpParse9Slot now delay < 1500

end Autoprize
