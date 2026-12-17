import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de setembre del 2005, sobre la detecció de triquines en les carns fresques de porcs domèstics engreixats i sacrificats per a l'autoconsum familiar i porcs senglars obtinguts en l'exercici de l'art de la caça (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20050928A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := [
    ⟨0, 10485760000, some 2, true⟩]

/-- Reglament, del 28 de setembre del 2005, sobre la detecció de triquines en les carns fresques de porcs domèstics engreixats i sacrificats per a l'autoconsum familiar i porcs senglars obtinguts en l'exercici de l'art de la caça

1 remisiones internas, 0 no resuelven. -/
theorem «R20050928A».remisiones : bienFormada «R20050928A» = true ∧ fallos «R20050928A» = [] := by
  decide +kernel

end AdLaw.Normas
