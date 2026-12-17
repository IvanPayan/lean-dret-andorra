import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de setembre del 2023, de seguretat en els treballs enfront del risc elèctric realitzats per l’operador del sistema elèctric i les entitats distribuïdores d’energia elèctrica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230920C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩,
    ⟨1, 10485760000, none, false⟩]

/-- Reglament, del 20 de setembre del 2023, de seguretat en els treballs enfront del risc elèctric realitzats per l’operador del sistema elèctric i les entitats distribuïdores d’energia elèctrica

2 remisiones internas, 0 no resuelven. -/
theorem «R20230920C».remisiones : bienFormada «R20230920C» = true ∧ fallos «R20230920C» = [] := by
  decide +kernel

end AdLaw.Normas
