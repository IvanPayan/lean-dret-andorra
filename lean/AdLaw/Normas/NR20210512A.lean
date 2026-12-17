import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 de maig del 2021, relatiu a les condicions de benestar i seguretat dels centres de detenció d’animals de companyia i el procediment per autoritzar, classificar i registrar els nuclis zoològics d’animals de companyia (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210512A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, some 1, false⟩,
    ⟨9, 2097152000, some 1, true⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨2, 4194304000, some 2, true⟩,
    ⟨4, 4194304000, some 2, false⟩,
    ⟨5, 4194304000, some 2, true⟩,
    ⟨6, 4194304000, some 2, false⟩,
    ⟨7, 4194304000, none, true⟩,
    ⟨8, 4194304000, none, false⟩,
    ⟨3, 6291456000, none, false⟩]

/-- Reglament, del 12 de maig del 2021, relatiu a les condicions de benestar i seguretat dels centres de detenció d’animals de companyia i el procediment per autoritzar, classificar i registrar els nuclis zoològics d’animals de companyia

10 remisiones internas, 0 no resuelven. -/
theorem «R20210512A».remisiones : bienFormada «R20210512A» = true ∧ fallos «R20210512A» = [] := by
  decide +kernel

end AdLaw.Normas
