import Init

def gridCapacity (d : Nat) : Nat := (d + 1) * (d + 1)

-- A variant: the actual aging cost controls the weighted bound,
-- while even a lower estimate of that cost controls the event count.
theorem aging_estimate_with_degree_extension
    (d D radius ageEstimate ageActual repair morph q p entropy : Nat)
    (hdegree : radius ≤ d + 1)
    (hdegGrow : d ≤ D)
    (hage : ageEstimate ≤ ageActual)
    (hq : 1 ≤ q)
    (hp : 1 ≤ p)
    (hcost : ageActual + repair * q + morph * p ≤ entropy)
    (hareaLimit : entropy ≤ radius * radius) :
    repair * q ≤ gridCapacity D - ageActual - morph * p ∧
    repair + morph ≤ gridCapacity D - ageEstimate := by
  have hdegreePlus : d + 1 ≤ D + 1 :=
    Nat.add_le_add hdegGrow (Nat.le_refl 1)
  have hradius : radius ≤ D + 1 := by
    omega
  have hsquare : radius * radius ≤ gridCapacity D := by
    exact Nat.mul_le_mul hradius hradius
  have hbudget : ageActual + repair * q + morph * p ≤ gridCapacity D := by
    omega
  have hrepair : repair ≤ repair * q := by
    have h : repair * 1 ≤ repair * q :=
      Nat.mul_le_mul (Nat.le_refl repair) hq
    simpa using h
  have hmorph : morph ≤ morph * p := by
    have h : morph * 1 ≤ morph * p :=
      Nat.mul_le_mul (Nat.le_refl morph) hp
    simpa using h
  constructor
  · omega
  · omega
