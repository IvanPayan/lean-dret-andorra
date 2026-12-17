import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 17/2017, del 20 d’octubre, de règim fiscal de les operacions de reorganització empresarial (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2017017» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨29360128064, [], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [], false, true⟩]
  citas := [
    ⟨37, 2097152000, none, false⟩,
    ⟨0, 4194304000, some 1, false⟩,
    ⟨1, 4194304000, some 2, false⟩,
    ⟨2, 4194304000, some 3, false⟩,
    ⟨3, 4194304000, some 4, false⟩,
    ⟨4, 4194304000, some 6, false⟩,
    ⟨6, 4194304000, some 6, false⟩,
    ⟨7, 4194304000, some 1, false⟩,
    ⟨8, 4194304000, some 2, false⟩,
    ⟨9, 4194304000, some 3, false⟩,
    ⟨10, 4194304000, some 4, false⟩,
    ⟨11, 4194304000, some 6, false⟩,
    ⟨12, 4194304000, some 1, false⟩,
    ⟨13, 4194304000, some 2, false⟩,
    ⟨14, 4194304000, some 3, false⟩,
    ⟨15, 4194304000, some 4, false⟩,
    ⟨16, 4194304000, some 3, false⟩,
    ⟨17, 4194304000, some 4, false⟩,
    ⟨23, 4194304000, some 6, false⟩,
    ⟨24, 4194304000, none, true⟩,
    ⟨25, 4194304000, none, true⟩,
    ⟨28, 4194304000, none, false⟩,
    ⟨30, 4194304000, none, false⟩,
    ⟨31, 4194304000, none, false⟩,
    ⟨35, 4194304000, none, false⟩,
    ⟨18, 6291456000, some 2, false⟩,
    ⟨19, 6291456000, some 1, false⟩,
    ⟨20, 6291456000, some 1, false⟩,
    ⟨21, 6291456000, some 2, false⟩,
    ⟨26, 6291456000, none, false⟩,
    ⟨33, 6291456000, some 2, false⟩,
    ⟨5, 10485760000, some 1, false⟩,
    ⟨22, 12582912000, none, false⟩,
    ⟨27, 16777216000, none, false⟩,
    ⟨34, 16777216000, some 1, false⟩,
    ⟨32, 31457280000, some 1, false⟩,
    ⟨29, 33554432000, none, false⟩,
    ⟨36, 33554432000, some 1, true⟩,
    ⟨38, 35651584000, none, false⟩]

/-- Llei 17/2017, del 20 d’octubre, de règim fiscal de les operacions de reorganització empresarial (Text refós sense caràcter oficial)

39 remisiones internas, 0 no resuelven. -/
theorem «L2017017».remisiones : bienFormada «L2017017» = true ∧ fallos «L2017017» = [] := by
  decide +kernel

end AdLaw.Normas
