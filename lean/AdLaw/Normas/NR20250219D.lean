import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 19 de febrer del 2025, relatiu a la creació i la utilització del segell oficial “Carn de qualitat de corder i cabrit transhumant d’Andorra” i la creació de l’ajut al foment per a la producció de “Carn de corder i cabrit transhumant d’Andorra” (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250219D» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [], false, true⟩]
  citas := [
    ⟨2, 8388608000, some 1, false⟩,
    ⟨0, 12582912000, some 6, false⟩,
    ⟨1, 12582912000, some 5, false⟩]

/-- Reglament, del 19 de febrer del 2025, relatiu a la creació i la utilització del segell oficial “Carn de qualitat de corder i cabrit transhumant d’Andorra” i la creació de l’ajut al foment per a la producció de “Carn de corder i cabrit transhumant d’Andorra”

3 remisiones internas, 0 no resuelven. -/
theorem «R20250219D».remisiones : bienFormada «R20250219D» = true ∧ fallos «R20250219D» = [] := by
  decide +kernel

end AdLaw.Normas
