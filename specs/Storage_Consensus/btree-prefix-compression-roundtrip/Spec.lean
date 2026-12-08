namespace Autoprize

structure DeltaKey where
  sharedLen : Nat
  suffix : List Nat

def commonPrefixLen : List Nat → List Nat → Nat
  | a :: as, b :: bs => if a == b then 1 + commonPrefixLen as bs else 0
  | _, _ => 0

def encodeKeys (prev : List Nat) : List (List Nat) → List DeltaKey
  | [] => []
  | k :: ks =>
      let p := commonPrefixLen prev k
      ⟨p, k.drop p⟩ :: encodeKeys k ks

def decodeKeys (prev : List Nat) : List DeltaKey → List (List Nat)
  | [] => []
  | d :: ds =>
      let k := prev.take d.sharedLen ++ d.suffix
      k :: decodeKeys k ds

def Statement : Prop :=
  ∀ (prev : List Nat) (keys : List (List Nat)),
    decodeKeys prev (encodeKeys prev keys) = keys

end Autoprize