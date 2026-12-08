namespace Autoprize

def checkedLoad (mem : List UInt8) (base offset width : Nat) : Option (List UInt8) :=
  if base + offset + width ≤ mem.length then
    some ((mem.drop (base + offset)).take width)
  else
    none

def Statement : Prop :=
  ∀ (mem : List UInt8) (base offset width : Nat),
    (∀ out, checkedLoad mem base offset width = some out ->
      base + offset + width ≤ mem.length ∧ out.length = width) ∧
    (base + offset + width > mem.length -> checkedLoad mem base offset width = none)

end Autoprize
