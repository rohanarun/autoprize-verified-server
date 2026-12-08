namespace Autoprize

def encodeVar128Aux : Nat → Nat → List Nat
  | 0, q => [q % 128]
  | fuel + 1, q =>
    if q < 128 then [q]
    else (q % 128 + 128) :: encodeVar128Aux fuel (q / 128)

def encodeVar128 (q : Nat) : List Nat :=
  encodeVar128Aux q q

def decodeVar128Aux : Nat → List Nat → Option Nat
  | _, [] => none
  | mult, b :: rest =>
    if b < 128 then
      if rest.isEmpty then some (b * mult) else none
    else
      match decodeVar128Aux (mult * 128) rest with
      | none => none
      | some hi => some ((b - 128) * mult + hi)

def encodeHpackInt (maxP v : Nat) : List Nat :=
  if v < maxP then [v]
  else maxP :: encodeVar128 (v - maxP)

def decodeHpackInt (maxP : Nat) : List Nat → Option Nat
  | [] => none
  | first :: rest =>
    if first < maxP then
      if rest.isEmpty then some first else none
    else if first = maxP then
      match decodeVar128Aux 1 rest with
      | none => none
      | some tail => some (maxP + tail)
    else none

def Statement : Prop :=
  ∀ (maxP v : Nat),
    0 < maxP → decodeHpackInt maxP (encodeHpackInt maxP v) = some v

end Autoprize
