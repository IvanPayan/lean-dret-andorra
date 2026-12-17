import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 92/2010, del 16 de desembre, d’horaris comercials i de dret al descans setmanal en diumenge per a les persones que treballen en el comerç (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2010092» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩]
  citas := [
    ⟨1, 2097152000, none, false⟩,
    ⟨0, 4194304000, some 2, false⟩,
    ⟨3, 4194304000, none, false⟩,
    ⟨5, 4194304000, none, false⟩,
    ⟨7, 4194304000, none, false⟩,
    ⟨9, 4194304000, none, false⟩,
    ⟨11, 4194304000, none, false⟩,
    ⟨15, 4194304000, none, false⟩,
    ⟨20, 4194304000, none, false⟩,
    ⟨25, 4194304000, none, false⟩,
    ⟨2, 6291456000, none, false⟩,
    ⟨4, 6291456000, none, false⟩,
    ⟨6, 6291456000, none, false⟩,
    ⟨8, 6291456000, none, false⟩,
    ⟨10, 6291456000, none, false⟩,
    ⟨12, 6291456000, none, false⟩,
    ⟨16, 6291456000, none, false⟩,
    ⟨21, 6291456000, none, false⟩,
    ⟨26, 6291456000, none, false⟩,
    ⟨13, 8388608000, none, false⟩,
    ⟨17, 8388608000, none, false⟩,
    ⟨22, 8388608000, none, false⟩,
    ⟨27, 8388608000, none, false⟩,
    ⟨14, 10485760000, none, false⟩,
    ⟨18, 10485760000, none, false⟩,
    ⟨23, 10485760000, none, false⟩,
    ⟨28, 10485760000, none, false⟩,
    ⟨31, 10485760000, some 2, false⟩,
    ⟨30, 12582912000, none, false⟩,
    ⟨19, 14680064000, none, false⟩,
    ⟨24, 14680064000, none, false⟩,
    ⟨29, 14680064000, none, false⟩]

/-- Llei 92/2010, del 16 de desembre, d’horaris comercials i de dret al descans setmanal en diumenge per a les persones que treballen en el comerç (Text refós sense caràcter oficial)

32 remisiones internas, 0 no resuelven. -/
theorem «L2010092».remisiones : bienFormada «L2010092» = true ∧ fallos «L2010092» = [] := by
  decide +kernel

end AdLaw.Normas
