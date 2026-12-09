namespace Autoprize

def PTls13EarlyExporter3Padded (n : Nat) : Nat := ((n + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ n : Nat, PTls13EarlyExporter3Padded n % 16 = 0

end Autoprize
