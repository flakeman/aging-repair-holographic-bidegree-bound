import Init

def gridCapacity (d : Nat) : Nat := (d + 1) * (d + 1)

theorem aging_morphogenesis_holographic_grid_bound
    (d D radius age repair morph q p entropy : Nat)
    (hdegree : radius ≤ d + 1)
    (hdegGrow : d ≤ D)
    (hquantRepair : 1 ≤ q)
    (hquantMorph : 1 ≤ p)
    (hsecondLaw : age + repair * q + morph * p ≤ entropy)
    (hholography : entropy ≤ radius * radius) :
    repair + morph ≤ gridCapacity d - age ∧
    repair * q ≤ gridCapacity d - age - morph * p ∧
    gridCapacity d ≤ gridCapacity D := by
  have harea : radius * radius ≤ gridCapacity d := by
    exact Nat.mul_le_mul hdegree hdegree
  have hbudget : age + repair * q + morph * p ≤ gridCapacity d := by
    omega
  have hrepair : repair ≤ repair * q := by
    have h : repair * 1 ≤ repair * q :=
      Nat.mul_le_mul (Nat.le_refl repair) hquantRepair
    simpa using h
  have hmorph : morph ≤ morph * p := by
    have h : morph * 1 ≤ morph * p :=
      Nat.mul_le_mul (Nat.le_refl morph) hquantMorph
    simpa using h
  have hdegreePlus : d + 1 ≤ D + 1 :=
    Nat.add_le_add hdegGrow (Nat.le_refl 1)
  have hcapacity : gridCapacity d ≤ gridCapacity D := by
    exact Nat.mul_le_mul hdegreePlus hdegreePlus
  constructor
  · omega
  constructor
  · omega
  · exact hcapacity
