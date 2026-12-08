namespace Autoprize

def matchSAN (pattern host : List String) : Bool :=
  match pattern with
  | "*" :: l1 :: l2 :: rest =>
    match host with
    | h :: t => (!h.isEmpty) && (t == l1 :: l2 :: rest)
    | [] => false
  | _ => pattern == host

def Statement : Prop :=
  (∀ (l1 l2 : String) (rest : List String),
    matchSAN ("*" :: l1 :: l2 :: rest) (l1 :: l2 :: rest) = false) ∧
  (∀ (a b l1 l2 : String) (rest : List String),
    matchSAN ("*" :: l1 :: l2 :: rest) (a :: b :: l1 :: l2 :: rest) = false) ∧
  (∀ (tld h : String),
    h ≠ "*" → matchSAN ["*", tld] [h, tld] = false) ∧
  (∀ (h l1 l2 : String) (rest : List String),
    h.isEmpty = false → matchSAN ("*" :: l1 :: l2 :: rest) (h :: l1 :: l2 :: rest) = true)

end Autoprize
