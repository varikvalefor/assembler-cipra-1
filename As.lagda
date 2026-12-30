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

record Arch : Set where

record Midju₁ {a} (r : Arch) (A : Set a) : Set a where
  field
    tcita : Lerpinsle
    ins : A

Bin : Set
Bin = {!!}

tmj₁ : (r : Arch) → List Lerpinsle → String ⊎ List (Midju₁ r Lerpinsle)
tmj₁ = {!!}

tmjLB : (r : Arch) → List (Midju₁ r Lerpinsle) → String ⊎ List (Midju₁ r Opcode)
tmjLB = λ r → {!!} ∘′ Data.List.map (decode r)
  where
  decode : (r : Arch) → Midju₁ r Lerpinsle → String ⊎ List (Midju₁ r Opcode)
  decode = {!!}

as : Arch → List Lerpinsle → String ⊎ Bin
as r = {!!} <=< tmjLB r <=< tmj₁ r
  where
  open RawMonad (⊎CL.monad _ _)
\end{code}
