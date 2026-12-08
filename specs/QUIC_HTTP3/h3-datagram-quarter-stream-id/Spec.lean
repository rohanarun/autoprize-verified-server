namespace Autoprize

def isClientBidi (streamId : Nat) : Prop :=
  streamId % 4 = 0

def toQuarter (streamId : Nat) : Nat := streamId / 4
def fromQuarter (q : Nat) : Nat := 4 * q

def Statement : Prop :=
  (∀ q : Nat, isClientBidi (fromQuarter q) ∧ toQuarter (fromQuarter q) = q) ∧
  (∀ sid : Nat, isClientBidi sid → fromQuarter (toQuarter sid) = sid)

end Autoprize
