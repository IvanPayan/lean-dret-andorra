import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’11 de maig del 2022, de mesures excepcionals per fer front a l’increment dels preus dels hidrocarburs i de modificació del Reglament d’impostos especials, del 27 de maig del 2010, i de la seva modificació del 5 de desembre del 2018 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220511B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, true⟩,
    ⟨1, 2097152000, none, true⟩,
    ⟨2, 2097152000, none, true⟩,
    ⟨3, 2097152000, none, true⟩,
    ⟨4, 2097152000, none, true⟩]

/-- Reglament, de l’11 de maig del 2022, de mesures excepcionals per fer front a l’increment dels preus dels hidrocarburs i de modificació del Reglament d’impostos especials, del 27 de maig del 2010, i de la seva modificació del 5 de desembre del 2018 (Text refós sense caràcter oficial)

5 remisiones internas, 0 no resuelven. -/
theorem «R20220511B».remisiones : bienFormada «R20220511B» = true ∧ fallos «R20220511B» = [] := by
  decide +kernel

end AdLaw.Normas
