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

Lerpinsle : Set
Lerpinsle = List ℕ

record Midju₁ {a} (A : Set a) : Set a where
  field
    tcita : Lerpinsle
    ins : A

Bin : Set
Bin = {!!}

tmj₁ : List Lerpinsle → String ⊎ List (Midju₁ Lerpinsle)
tmj₁ = {!!}

tmjLB : List (Midju₁ Lerpinsle) → String ⊎ List (Midju₁ $ Σ ℕ 𝔽)
tmjLB = {!!}

as : List Lerpinsle → String ⊎ Bin
as = λ l → tmj₁ l ▹_ $ Data.Sum.[_,_]′ Data.Sum.inj₁ $ Data.Sum.[_,_]′ Data.Sum.inj₁ {!!} ∘′ tmjLB
\end{code}
