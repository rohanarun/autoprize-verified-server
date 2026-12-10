namespace Autoprize

def PM1MemsafeCheckedAddU649Zeroize (xs : List Nat) : List Nat := xs.map (fun _ => 0)

def Statement : Prop :=
  ∀ xs : List Nat, (PM1MemsafeCheckedAddU649Zeroize xs).length = xs.length ∧
    ∀ x, x ∈ PM1MemsafeCheckedAddU649Zeroize xs → x = 0

end Autoprize
