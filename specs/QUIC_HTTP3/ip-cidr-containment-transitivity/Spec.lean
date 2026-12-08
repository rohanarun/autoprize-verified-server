namespace Autoprize

structure Cidr where
  net : Nat
  maskLen : Nat
  deriving DecidableEq, Repr

def inCidr (ip : Nat) (c : Cidr) : Prop :=
  ip / (2 ^ (32 - c.maskLen)) = c.net / (2 ^ (32 - c.maskLen))

def cidrSubset (sub sup : Cidr) : Prop :=
  sup.maskLen ≤ sub.maskLen ∧ inCidr sub.net sup

def Statement : Prop :=
  (∀ c : Cidr, cidrSubset c c) ∧
  (∀ a b c : Cidr, a.maskLen ≤ 32 → b.maskLen ≤ 32 → c.maskLen ≤ 32 →
    cidrSubset a b → cidrSubset b c → cidrSubset a c) ∧
  (∀ (ip : Nat) (sub sup : Cidr), sub.maskLen ≤ 32 → sup.maskLen ≤ 32 →
    cidrSubset sub sup → inCidr ip sub → inCidr ip sup)

end Autoprize