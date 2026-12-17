import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de la traducció i/o la interpretació jurades, del 20 de juny de 1996 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19960620A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨1, 4194304000, none, false⟩,
    ⟨0, 8388608000, none, false⟩]

/-- Llei de la traducció i/o la interpretació jurades, del 20 de juny de 1996 (Text refós sense caràcter oficial)

2 remisiones internas, 0 no resuelven. -/
theorem «L19960620A».remisiones : bienFormada «L19960620A» = true ∧ fallos «L19960620A» = [] := by
  decide +kernel

end AdLaw.Normas
