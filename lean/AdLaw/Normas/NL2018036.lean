import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 36/2018, del 20 de desembre, de conglomerats financers (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2018036» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨15, 2097152000, none, false⟩,
    ⟨6, 4194304000, some 16, false⟩,
    ⟨7, 4194304000, some 16, false⟩,
    ⟨8, 4194304000, some 16, false⟩,
    ⟨12, 4194304000, none, true⟩,
    ⟨0, 6291456000, some 2, true⟩,
    ⟨1, 6291456000, some 3, true⟩,
    ⟨2, 6291456000, some 1, true⟩,
    ⟨3, 6291456000, some 2, true⟩,
    ⟨4, 6291456000, some 3, true⟩,
    ⟨13, 6291456000, none, true⟩,
    ⟨19, 6291456000, some 2, true⟩,
    ⟨20, 6291456000, some 3, true⟩,
    ⟨22, 6291456000, none, false⟩,
    ⟨23, 6291456000, some 2, true⟩,
    ⟨9, 8388608000, none, true⟩,
    ⟨14, 10485760000, none, true⟩,
    ⟨5, 14680064000, none, true⟩,
    ⟨10, 14680064000, none, false⟩,
    ⟨11, 14680064000, none, false⟩,
    ⟨16, 14680064000, none, false⟩,
    ⟨17, 14680064000, none, false⟩,
    ⟨21, 14680064000, none, true⟩,
    ⟨18, 25165824000, none, false⟩]

/-- Llei 36/2018, del 20 de desembre, de conglomerats financers (Text refós sense caràcter oficial)

24 remisiones internas, 0 no resuelven. -/
theorem «L2018036».remisiones : bienFormada «L2018036» = true ∧ fallos «L2018036» = [] := by
  decide +kernel

end AdLaw.Normas
