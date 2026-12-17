import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 14 d’octubre del 2026, de les societats anònimes amb objecte esportiu (SAOE). (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20261014A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨1, 10485760000, none, true⟩,
    ⟨4, 10485760000, some 4, false⟩,
    ⟨3, 12582912000, some 1, true⟩,
    ⟨0, 18874368000, none, false⟩,
    ⟨5, 23068672000, some 1, false⟩,
    ⟨2, 25165824000, none, true⟩,
    ⟨6, 29360128000, some 4, false⟩]

/-- Reglament, del 14 d’octubre del 2026, de les societats anònimes amb objecte esportiu (SAOE).

7 remisiones internas, 0 no resuelven. -/
theorem «R20261014A».remisiones : bienFormada «R20261014A» = true ∧ fallos «R20261014A» = [] := by
  decide +kernel

end AdLaw.Normas
