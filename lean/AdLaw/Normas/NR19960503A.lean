import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 de maig de 1996, d'aplicació de l'article 25 de la Llei qualificada de la nacionalitat (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «R19960503A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := []

/-- Reglament, del 3 de maig de 1996, d'aplicació de l'article 25 de la Llei qualificada de la nacionalitat (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «R19960503A».remisiones : bienFormada «R19960503A» = true ∧ fallos «R19960503A» = [] := by
  decide +kernel

end AdLaw.Normas
