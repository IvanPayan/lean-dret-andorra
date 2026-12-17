import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de desembre del 2017, del règim fiscal d’operacions de reorganització empresarial, i la modificació del Reglament de l’impost sobre societats i la del Reglament de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries — cuerpo 0: texto principal (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20171206A_c0» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩]
  citas := []

/-- Reglament, del 6 de desembre del 2017, del règim fiscal d’operacions de reorganització empresarial, i la modificació del Reglament de l’impost sobre societats i la del Reglament de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries — cuerpo 0: texto principal

0 remisiones internas, 0 no resuelven. -/
theorem «R20171206A_c0».remisiones : bienFormada «R20171206A_c0» = true ∧ fallos «R20171206A_c0» = [] := by
  decide +kernel

/-- Reglament, del 6 de desembre del 2017, del règim fiscal d’operacions de reorganització empresarial, i la modificació del Reglament de l’impost sobre societats i la del Reglament de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries — cuerpo 1: Reglament del règim fiscal de les operacions de reorganització empresarial (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20171206A_c1» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩]
  citas := []

/-- Reglament, del 6 de desembre del 2017, del règim fiscal d’operacions de reorganització empresarial, i la modificació del Reglament de l’impost sobre societats i la del Reglament de l’impost sobre les plusvàlues en les transmissions patrimonials immobiliàries — cuerpo 1: Reglament del règim fiscal de les operacions de reorganització empresarial

0 remisiones internas, 0 no resuelven. -/
theorem «R20171206A_c1».remisiones : bienFormada «R20171206A_c1» = true ∧ fallos «R20171206A_c1» = [] := by
  decide +kernel

end AdLaw.Normas
