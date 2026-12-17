import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 19 de juny del 2013, de prestació de serveis del Centre Hospitalari Andorrà a professionals de la salut que desenvolupen activitats privades (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20130619A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨1, 2097152000, none, false⟩,
    ⟨0, 10485760000, none, true⟩]

/-- Reglament, del 19 de juny del 2013, de prestació de serveis del Centre Hospitalari Andorrà a professionals de la salut que desenvolupen activitats privades

2 remisiones internas, 0 no resuelven. -/
theorem «R20130619A».remisiones : bienFormada «R20130619A» = true ∧ fallos «R20130619A» = [] := by
  decide +kernel

end AdLaw.Normas
