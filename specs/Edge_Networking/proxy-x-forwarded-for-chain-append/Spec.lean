namespace Autoprize

def appendHop (xff : List Nat) (peerIp : Nat) : List Nat :=
  xff ++ [peerIp]

def appendChain (xff : List Nat) : List Nat → List Nat
  | [] => xff
  | ip :: rest => appendChain (appendHop xff ip) rest

def Statement : Prop :=
  (∀ (xff trusted : List Nat), appendChain xff trusted = xff ++ trusted) ∧
  (∀ (spoofed xff : List Nat) (edgeIp : Nat),
    (appendHop (spoofed ++ xff) edgeIp).getLast? = some edgeIp)

end Autoprize