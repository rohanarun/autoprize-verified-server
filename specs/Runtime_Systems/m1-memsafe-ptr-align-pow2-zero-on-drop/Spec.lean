namespace Autoprize

def PM1MemsafePtrAlignPow29Zeroize (xs : List Nat) : List Nat := xs.map (fun _ => 0)

def Statement : Prop :=
  ∀ xs : List Nat, (PM1MemsafePtrAlignPow29Zeroize xs).length = xs.length ∧
    ∀ x, x ∈ PM1MemsafePtrAlignPow29Zeroize xs → x = 0

end Autoprize
