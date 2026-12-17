import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 44/2014, del 18 de desembre, de l’embargament (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014044» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨25165824064, [1, 2, 3, 4, 5], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨6, 14680064000, none, false⟩,
    ⟨1, 16777216000, none, false⟩,
    ⟨3, 18874368000, some 2, false⟩,
    ⟨2, 20971520000, none, false⟩,
    ⟨7, 23068672000, none, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨4, 37748736000, some 2, true⟩,
    ⟨8, 39845888000, none, false⟩,
    ⟨9, 39845888000, none, false⟩]

/-- Llei 44/2014, del 18 de desembre, de l’embargament (Text refós sense caràcter oficial)

10 remisiones internas, 0 no resuelven. -/
theorem «L2014044».remisiones : bienFormada «L2014044» = true ∧ fallos «L2014044» = [] := by
  decide +kernel

end AdLaw.Normas
