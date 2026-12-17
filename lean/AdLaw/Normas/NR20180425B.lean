import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 d’abril del 2018, del Registre d’Ocupació d’Allotjaments Turístics (ROAT) (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20180425B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩,
    ⟨1, 6291456000, none, true⟩,
    ⟨7, 6291456000, none, true⟩,
    ⟨4, 8388608000, none, true⟩,
    ⟨2, 14680064000, none, false⟩,
    ⟨6, 25165824000, some 3, true⟩,
    ⟨3, 27262976000, none, true⟩,
    ⟨5, 27262976000, none, true⟩]

/-- Reglament, del 25 d’abril del 2018, del Registre d’Ocupació d’Allotjaments Turístics (ROAT) (Text refós sense caràcter oficial)

8 remisiones internas, 0 no resuelven. -/
theorem «R20180425B».remisiones : bienFormada «R20180425B» = true ∧ fallos «R20180425B» = [] := by
  decide +kernel

end AdLaw.Normas
