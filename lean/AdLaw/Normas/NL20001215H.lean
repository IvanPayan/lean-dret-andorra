import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei sobre transmissions patrimonials immobiliàries, del 15 de desembre del 2000 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20001215H» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨0, 10485760000, none, false⟩]

/-- Llei sobre transmissions patrimonials immobiliàries, del 15 de desembre del 2000 (Text refós sense caràcter oficial)

1 remisiones internas, 0 no resuelven. -/
theorem «L20001215H».remisiones : bienFormada «L20001215H» = true ∧ fallos «L20001215H» = [] := by
  decide +kernel

end AdLaw.Normas
