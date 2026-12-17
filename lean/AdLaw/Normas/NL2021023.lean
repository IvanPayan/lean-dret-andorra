import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 23/2021, del 14 d’octubre, de taxes de l’Agència de Qualitat de l’Ensenyament Superior d’Andorra (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2021023» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := []

/-- Llei 23/2021, del 14 d’octubre, de taxes de l’Agència de Qualitat de l’Ensenyament Superior d’Andorra (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L2021023».remisiones : bienFormada «L2021023» = true ∧ fallos «L2021023» = [] := by
  decide +kernel

end AdLaw.Normas
