namespace Autoprize

def PQuicInitialSalt8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PQuicInitialSalt8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PQuicInitialSalt8RatchetGen n g = g + n

end Autoprize
