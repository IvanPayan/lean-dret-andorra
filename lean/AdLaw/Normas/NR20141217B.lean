import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 de desembre del 2014, regulador de les condicions i el procediment en l’execució de les penes i les mesures de treballs o serveis en benefici de la comunitat (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20141217B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩,
    ⟨10, 8388608000, none, false⟩,
    ⟨1, 10485760000, none, false⟩,
    ⟨5, 10485760000, none, false⟩,
    ⟨2, 12582912000, some 1, false⟩,
    ⟨3, 12582912000, some 1, false⟩,
    ⟨6, 14680064000, none, false⟩,
    ⟨7, 16777216000, some 2, false⟩,
    ⟨8, 16777216000, some 2, false⟩,
    ⟨9, 16777216000, some 3, false⟩,
    ⟨4, 23068672000, none, false⟩]

/-- Reglament, del 17 de desembre del 2014, regulador de les condicions i el procediment en l’execució de les penes i les mesures de treballs o serveis en benefici de la comunitat

11 remisiones internas, 0 no resuelven. -/
theorem «R20141217B».remisiones : bienFormada «R20141217B» = true ∧ fallos «R20141217B» = [] := by
  decide +kernel

end AdLaw.Normas
