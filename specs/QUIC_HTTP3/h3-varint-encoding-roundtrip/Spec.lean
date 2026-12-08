namespace Autoprize

structure EncodedVarint where
  tag : Nat
  payload : Nat
  deriving DecidableEq, Repr

def encodeVarint (v : Nat) : Option EncodedVarint :=
  if v < 64 then some { tag := 0, payload := v }
  else if v < 16384 then some { tag := 1, payload := v }
  else if v < 1073741824 then some { tag := 2, payload := v }
  else if v < 4611686018427387904 then some { tag := 3, payload := v }
  else none

def varintByteLen (ev : EncodedVarint) : Nat :=
  match ev.tag with
  | 0 => 1
  | 1 => 2
  | 2 => 4
  | _ => 8

def decodeVarint (ev : EncodedVarint) : Option Nat :=
  match ev.tag with
  | 0 => if ev.payload < 64 then some ev.payload else none
  | 1 => if ev.payload < 16384 then some ev.payload else none
  | 2 => if ev.payload < 1073741824 then some ev.payload else none
  | 3 => if ev.payload < 4611686018427387904 then some ev.payload else none
  | _ => none

def Statement : Prop :=
  (∀ v : Nat, v < 4611686018427387904 →
    ∃ ev, encodeVarint v = some ev ∧ decodeVarint ev = some v) ∧
  (∀ v1 v2 : Nat, ∀ e1 e2 : EncodedVarint,
    v1 <= v2 → encodeVarint v1 = some e1 → encodeVarint v2 = some e2 →
    varintByteLen e1 <= varintByteLen e2)

end Autoprize
