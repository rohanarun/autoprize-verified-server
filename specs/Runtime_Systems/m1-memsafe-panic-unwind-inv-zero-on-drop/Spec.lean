namespace Autoprize

def PM1MemsafePanicUnwindInv9Zeroize (xs : List Nat) : List Nat := xs.map (fun _ => 0)

def Statement : Prop :=
  ∀ xs : List Nat, (PM1MemsafePanicUnwindInv9Zeroize xs).length = xs.length ∧
    ∀ x, x ∈ PM1MemsafePanicUnwindInv9Zeroize xs → x = 0

end Autoprize
