import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 23/2014, del 30 d’octubre, qualificada de creació i de regulació del pla de pensions de la funció pública (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014023» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨8, 4194304000, none, false⟩,
    ⟨12, 8388608000, some 2, false⟩,
    ⟨2, 10485760000, some 1, false⟩,
    ⟨3, 10485760000, some 3, false⟩,
    ⟨4, 10485760000, some 3, false⟩,
    ⟨5, 10485760000, some 3, false⟩,
    ⟨9, 10485760000, some 2, false⟩,
    ⟨10, 10485760000, some 2, false⟩,
    ⟨11, 10485760000, some 2, false⟩,
    ⟨6, 14680064000, some 3, false⟩,
    ⟨7, 14680064000, some 4, false⟩,
    ⟨13, 14680064000, some 4, true⟩,
    ⟨14, 14680064000, some 4, true⟩,
    ⟨15, 14680064000, some 3, false⟩,
    ⟨17, 29360128000, none, false⟩,
    ⟨16, 31457280000, some 1, false⟩,
    ⟨18, 31457280000, none, false⟩]

/-- Llei 23/2014, del 30 d’octubre, qualificada de creació i de regulació del pla de pensions de la funció pública

19 remisiones internas, 0 no resuelven. -/
theorem «L2014023».remisiones : bienFormada «L2014023» = true ∧ fallos «L2014023» = [] := by
  decide +kernel

end AdLaw.Normas
