import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 30 de maig del 2018 , relatiu a les condicions de salut animal que regeixen el moviment i la importació d’èquids (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20180530C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨33554432000, [], false, true⟩]
  citas := [
    ⟨1, 8388608000, none, false⟩,
    ⟨5, 8388608000, some 1, false⟩,
    ⟨6, 8388608000, some 5, false⟩,
    ⟨7, 8388608000, some 4, false⟩,
    ⟨13, 8388608000, some 4, false⟩,
    ⟨15, 8388608000, none, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨3, 10485760000, none, true⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨8, 10485760000, some 2, false⟩,
    ⟨9, 10485760000, some 6, false⟩,
    ⟨16, 10485760000, none, false⟩,
    ⟨0, 12582912000, none, false⟩,
    ⟨14, 12582912000, none, false⟩,
    ⟨10, 20971520000, some 2, false⟩,
    ⟨12, 20971520000, none, false⟩,
    ⟨11, 25165824000, none, false⟩]

/-- Reglament, del 30 de maig del 2018 , relatiu a les condicions de salut animal que regeixen el moviment i la importació d’èquids

17 remisiones internas, 0 no resuelven. -/
theorem «R20180530C».remisiones : bienFormada «R20180530C» = true ∧ fallos «R20180530C» = [] := by
  decide +kernel

end AdLaw.Normas
