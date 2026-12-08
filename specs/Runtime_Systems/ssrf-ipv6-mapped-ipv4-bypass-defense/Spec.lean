namespace Autoprize

structure V4 where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

inductive IpAddr where
  | v4 (ip : V4)
  | v6MappedV4 (ip : V4)
  | v6Loopback
  | v6Public (hi lo : Nat)
  deriving DecidableEq, Repr

def isPrivateV4 (ip : V4) : Bool :=
  ip.a == 10 || ip.a == 127 || (ip.a == 169 && ip.b == 254) || (ip.a == 192 && ip.b == 168)

def allowAddr : IpAddr → Bool
  | .v4 ip => !isPrivateV4 ip
  | .v6MappedV4 ip => !isPrivateV4 ip
  | .v6Loopback => false
  | .v6Public _ _ => true

def Statement : Prop :=
  (∀ ip : V4, allowAddr (.v6MappedV4 ip) = allowAddr (.v4 ip)) ∧
  (allowAddr (.v6MappedV4 { a := 127, b := 0, c := 0, d := 1 }) = false) ∧
  (allowAddr (.v6MappedV4 { a := 169, b := 254, c := 169, d := 254 }) = false) ∧
  (allowAddr .v6Loopback = false)

end Autoprize