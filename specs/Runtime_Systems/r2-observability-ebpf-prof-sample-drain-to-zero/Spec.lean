namespace Autoprize

def PEbpfProfSample6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PEbpfProfSample6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PEbpfProfSample6Drain n n = 0

end Autoprize
