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

Lerpinsle : Set
Lerpinsle = List ℕ

Opcode : Set
Opcode = Σ ℕ 𝔽

record Midju₁ {a} (A : Set a) : Set a where
  field
    tcita : Lerpinsle
    ins : A

Bin : Set
Bin = {!!}

tmj₁ : List Lerpinsle → String ⊎ List (Midju₁ Lerpinsle)
tmj₁ = {!!}

tmjLB : List (Midju₁ Lerpinsle) → String ⊎ List (Midju₁ $ Opcode)
tmjLB = {!!}

as : List Lerpinsle → String ⊎ Bin
as = {!!} <=< tmjLB <=< tmj₁
  where
  open RawMonad (⊎CL.monad _ _)
\end{code}
