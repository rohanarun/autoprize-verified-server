namespace Autoprize

def PProxyDrain5031Step (st : Nat) : Nat := if st < 6 then st + 1 else 6

def PProxyDrain5031Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PProxyDrain5031Run n (PProxyDrain5031Step s)

def Statement : Prop :=
  ∀ n : Nat, PProxyDrain5031Run n 6 = 6

end Autoprize
