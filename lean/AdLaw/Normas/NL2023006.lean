import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 6/2023, del 19 de gener, de mesures urgents per a la millora del poder adquisitiu de la ciutadania i en matèria d’arrendaments d’habitatge (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2023006» : Norma where
  articulos := [
    ⟨2097152000, [], true, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], true, true⟩,
    ⟨8388608000, [1, 2], false, true⟩]
  citas := []

/-- Llei 6/2023, del 19 de gener, de mesures urgents per a la millora del poder adquisitiu de la ciutadania i en matèria d’arrendaments d’habitatge (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L2023006».remisiones : bienFormada «L2023006» = true ∧ fallos «L2023006» = [] := by
  decide +kernel

end AdLaw.Normas
