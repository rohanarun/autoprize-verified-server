namespace Autoprize

structure BaggageItem where
  keyId   : Nat
  byteLen : Nat

structure BaggageState where
  maxEntries : Nat
  maxBytes   : Nat
  items      : List BaggageItem
  usedBytes  : Nat

def sumBytes : List BaggageItem -> Nat
  | [] => 0
  | x :: xs => x.byteLen + sumBytes xs

def addBaggage (s : BaggageState) (item : BaggageItem) : BaggageState :=
  if s.items.length < s.maxEntries && s.usedBytes + item.byteLen ≤ s.maxBytes then
    { s with items := item :: s.items, usedBytes := s.usedBytes + item.byteLen }
  else
    s

def runBaggage (maxEntries maxBytes : Nat) (incoming : List BaggageItem) : BaggageState :=
  incoming.foldl addBaggage
    { maxEntries := maxEntries, maxBytes := maxBytes, items := [], usedBytes := 0 }

def Statement : Prop :=
  ∀ (maxEntries maxBytes : Nat) (incoming : List BaggageItem),
    let sf := runBaggage maxEntries maxBytes incoming
    sf.items.length ≤ maxEntries ∧
    sf.usedBytes ≤ maxBytes ∧
    sf.usedBytes = sumBytes sf.items

end Autoprize
