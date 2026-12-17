import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei qualificada d'extradició, del 28 de novembre de 1996 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19961128D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩]
  citas := [
    ⟨9, 4194304000, none, true⟩,
    ⟨1, 6291456000, none, false⟩,
    ⟨3, 6291456000, none, true⟩,
    ⟨10, 6291456000, none, false⟩,
    ⟨5, 12582912000, none, false⟩,
    ⟨0, 14680064000, none, false⟩,
    ⟨4, 14680064000, none, false⟩,
    ⟨7, 14680064000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨8, 16777216000, none, false⟩,
    ⟨2, 18874368000, some 2, false⟩,
    ⟨11, 23068672000, none, true⟩,
    ⟨12, 25165824000, none, true⟩,
    ⟨13, 29360128000, some 2, false⟩]

/-- Llei qualificada d'extradició, del 28 de novembre de 1996 (Text refós sense caràcter oficial)

14 remisiones internas, 0 no resuelven. -/
theorem «L19961128D».remisiones : bienFormada «L19961128D» = true ∧ fallos «L19961128D» = [] := by
  decide +kernel

end AdLaw.Normas
