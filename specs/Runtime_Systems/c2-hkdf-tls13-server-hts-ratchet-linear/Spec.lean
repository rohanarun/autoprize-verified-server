namespace Autoprize

def PTls13ServerHts8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PTls13ServerHts8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PTls13ServerHts8RatchetGen n g = g + n

end Autoprize
