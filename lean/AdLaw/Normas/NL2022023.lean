import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 23/2022, del 9 de juny, del Fòrum Nacional de la Joventut d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022023» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [], false, true⟩]
  citas := [
    ⟨0, 20971520000, some 8, false⟩,
    ⟨1, 35651584000, none, false⟩,
    ⟨2, 35651584000, none, false⟩,
    ⟨3, 35651584000, none, false⟩,
    ⟨4, 37748736000, none, true⟩]

/-- Llei 23/2022, del 9 de juny, del Fòrum Nacional de la Joventut d’Andorra

5 remisiones internas, 0 no resuelven. -/
theorem «L2022023».remisiones : bienFormada «L2022023» = true ∧ fallos «L2022023» = [] := by
  decide +kernel

end AdLaw.Normas
