namespace Autoprize

def encodeRIC (maxEntries ric : Nat) : Nat :=
  if ric = 0 then 0 else (ric % (2 * maxEntries)) + 1

def decodeRIC (maxEntries totalInserts enc : Nat) : Option Nat :=
  if enc = 0 then some 0
  else
    let fullRange := 2 * maxEntries
    if fullRange = 0 || fullRange < enc then none
    else
      let maxVal := totalInserts + maxEntries
      let maxWrapped := (maxVal / fullRange) * fullRange
      let cand := maxWrapped + (enc - 1)
      let res :=
        if maxVal < cand then
          if cand <= fullRange then 0 else cand - fullRange
        else cand
      if res = 0 then none else some res

def Statement : Prop :=
  ∀ (maxEntries totalInserts ric : Nat),
    0 < maxEntries →
    ric <= totalInserts →
    totalInserts - ric < maxEntries →
    decodeRIC maxEntries totalInserts (encodeRIC maxEntries ric) = some ric

end Autoprize
