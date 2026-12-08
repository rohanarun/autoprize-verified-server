namespace Autoprize

structure GrpcMsg where
  compressed : Bool
  payload : List Nat
  deriving DecidableEq, Repr

def flagByte (b : Bool) : Nat := if b then 1 else 0

def encodeGrpc : List GrpcMsg → List Nat
  | [] => []
  | m :: ms => flagByte m.compressed :: m.payload.length :: (m.payload ++ encodeGrpc ms)

def decodeGrpc : Nat → List Nat → Option (List GrpcMsg)
  | _, [] => some []
  | 0, _ :: _ => none
  | fuel + 1, flag :: len :: rest =>
    if 1 < flag then none
    else if rest.length < len then none
    else
      match decodeGrpc fuel (rest.drop len) with
      | none => none
      | some tail => some ({ compressed := flag == 1, payload := rest.take len } :: tail)
  | _ + 1, [_] => none

def Statement : Prop :=
  (∀ (msgs : List GrpcMsg),
    decodeGrpc msgs.length (encodeGrpc msgs) = some msgs) ∧
  (∀ (fuel flag len : Nat) (rest : List Nat),
    2 <= flag → decodeGrpc (fuel + 1) (flag :: len :: rest) = none)

end Autoprize
