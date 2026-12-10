namespace Autoprize

def PM1MemsafeZeroOnDrop9Zeroize (xs : List Nat) : List Nat := xs.map (fun _ => 0)

def Statement : Prop :=
  ∀ xs : List Nat, (PM1MemsafeZeroOnDrop9Zeroize xs).length = xs.length ∧
    ∀ x, x ∈ PM1MemsafeZeroOnDrop9Zeroize xs → x = 0

end Autoprize
