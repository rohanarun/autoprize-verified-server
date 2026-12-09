namespace Autoprize

def PEbpfTcpHdrParse9Slot (now delay : Nat) : Nat := (now + delay) % 1500

def Statement : Prop :=
  ∀ now delay : Nat, PEbpfTcpHdrParse9Slot now delay < 1500

end Autoprize
