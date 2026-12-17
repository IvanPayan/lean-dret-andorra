import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de maig del 2024, relatiu a la compensació de danys i perjudicis causats a l’agricultura i la ramaderia per les espècies de fauna protegides en perill d’extinció o en un grau d’amenaça superior (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240522A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨4, 4194304000, some 1, true⟩,
    ⟨6, 4194304000, some 1, true⟩,
    ⟨0, 6291456000, some 4, false⟩,
    ⟨1, 6291456000, some 4, true⟩,
    ⟨2, 6291456000, some 4, true⟩,
    ⟨3, 6291456000, some 4, true⟩,
    ⟨5, 8388608000, some 5, false⟩,
    ⟨7, 8388608000, some 5, false⟩]

/-- Reglament, del 22 de maig del 2024, relatiu a la compensació de danys i perjudicis causats a l’agricultura i la ramaderia per les espècies de fauna protegides en perill d’extinció o en un grau d’amenaça superior

8 remisiones internas, 0 no resuelven. -/
theorem «R20240522A».remisiones : bienFormada «R20240522A» = true ∧ fallos «R20240522A» = [] := by
  decide +kernel

end AdLaw.Normas
