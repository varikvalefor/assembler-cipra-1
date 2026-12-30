\begin{code}
open import Function
  using (
    _∘′_;
    _$_
  )
  renaming (
    _|>_ to _▹_
  )
open import Data.Nat
  using (
    ℕ
  )
open import Data.Fin
  using (
  )
  renaming (
    Fin to 𝔽
  )
open import Data.Sum
  as ⊎
  using (
    _⊎_
  )
open import Data.Bool
  using (
  )
  renaming (
    if_then_else_ to if
  )
open import Data.List
  using (
    List
  )
open import Data.String
  using (
    String
  )
open import Data.Product
  using (
    Σ
  )
open import Category.Monad
  using (
    RawMonad
  )
open import Data.Sum.Categorical.Left
  as ⊎CL
  using (
  )

inj₁s : ∀ {a b} → {A : Set a} → {B : Set b}
      → List $ A ⊎ B
      → List A
inj₁s = {!!}

inj₂s : ∀ {a b} → {A : Set a} → {B : Set b}
      → List $ A ⊎ B
      → List B
inj₂s = {!!}

Lerpinsle : Set
Lerpinsle = List ℕ

Opcode : Set
Opcode = Σ ℕ 𝔽

record Arch : Set where

record Midju₁ {a} (r : Arch) (A : Set a) : Set a where
  field
    tcita : Lerpinsle
    ins : A

Err : Set
Err = List String

Bin : Set
Bin = {!!}

tmj₁ : (r : Arch) → List Lerpinsle → Err ⊎ List (Midju₁ r Lerpinsle)
tmj₁ = {!!}

module tmjLB (r : Arch) where
  summ : List $ Err ⊎ List (Midju₁ r Opcode) → Err ⊎ List (Midju₁ r Opcode)
  summ x = if (Data.List.null $ inj₁s x) ops errs
    where
    ops = ⊎.inj₂ $ Data.List.concat $ inj₂s x
    errs = ⊎.inj₁ $ Data.List.concat $ inj₁s x

  main : List (Midju₁ r Lerpinsle) → Err ⊎ List (Midju₁ r Opcode)
  main = summ ∘′ Data.List.map decode
    where
    decode : Midju₁ r Lerpinsle → Err ⊎ List (Midju₁ r Opcode)
    decode = {!!}

tmjLB = tmjLB.main

as : Arch → List Lerpinsle → Err ⊎ Bin
as r = {!!} <=< tmjLB r <=< tmj₁ r
  where
  open RawMonad (⊎CL.monad _ _)
\end{code}
