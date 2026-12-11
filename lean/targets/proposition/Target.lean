import Mathlib

def wishpool_target_prop : Prop :=
  let alphabet := Fin 3
  let reflect (perm : alphabet → alphabet) (word : List alphabet) : List alphabet :=
    (word.map perm).reverse
  let readPrefix (u : ℕ → alphabet) (length : ℕ) : List alphabet :=
    List.ofFn (fun i : Fin length => u i.val)
  let startsWith (word initial : List alphabet) : Prop :=
    ∃ suffix : List alphabet, word = initial ++ suffix
  let isClosure (perm : alphabet → alphabet) (initial word : List alphabet) : Prop :=
    startsWith word initial ∧ reflect perm word = word ∧
      ∀ other : List alphabet, startsWith other initial → reflect perm other = other →
        word.length ≤ other.length
  ∀ (k : ℕ) (a b : alphabet) (exchange : alphabet → alphabet)
    (delta : ℕ → alphabet) (sigma : ℕ → alphabet → alphabet)
    (u : ℕ → alphabet) (W : ℕ → List alphabet),
    Function.Involutive exchange →
    (∃ x : alphabet, exchange x ≠ x) →
    exchange a = b →
    (∀ n : ℕ, Function.Involutive (sigma n)) →
    (∀ j : ℕ,
      delta (k + 2 * j + 1) = a ∧ sigma (k + 2 * j + 1) = id ∧
      delta (k + 2 * j + 2) = b ∧ sigma (k + 2 * j + 2) = exchange) →
    W 0 = [] →
    (∀ n : ℕ, isClosure (sigma (n + 1)) (W n ++ [delta (n + 1)]) (W (n + 1))) →
    (∀ n : ℕ, W n = readPrefix u (W n).length) →
    ∃ N : ℕ, ∀ m : ℕ, (W N).length < m →
      (∃ perm : alphabet → alphabet,
        Function.Involutive perm ∧ reflect perm (readPrefix u m) = readPrefix u m) →
      ∃ n : ℕ, N < n ∧ W n = readPrefix u m
