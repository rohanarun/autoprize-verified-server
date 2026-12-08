namespace Autoprize

structure Ipv4 where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def isBlockedIpv4 (ip : Ipv4) : Bool :=
  ip.a == 0 ||
  ip.a == 10 ||
  ip.a == 127 ||
  (ip.a == 169 && ip.b == 254) ||
  (ip.a == 172 && decide (16 ≤ ip.b ∧ ip.b ≤ 31)) ||
  (ip.a == 192 && ip.b == 168)

def allowEgressIp (ip : Ipv4) : Bool :=
  !isBlockedIpv4 ip

def Statement : Prop :=
  (allowEgressIp { a := 169, b := 254, c := 169, d := 254 } = false) ∧
  (allowEgressIp { a := 127, b := 0, c := 0, d := 1 } = false) ∧
  (∀ b c d : Nat, allowEgressIp { a := 10, b := b, c := c, d := d } = false) ∧
  (∀ c d : Nat, allowEgressIp { a := 192, b := 168, c := c, d := d } = false) ∧
  (∀ ip : Ipv4, allowEgressIp ip = true → ip.a ≠ 10 ∧ ip.a ≠ 127 ∧ !(ip.a == 169 && ip.b == 254))

end Autoprize