import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, 15 de març del 2012, pel qual es regula la publicitat de medicaments destinada al públic (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20120315A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨1, 6291456000, some 5, false⟩,
    ⟨0, 8388608000, none, false⟩]

/-- Reglament, 15 de març del 2012, pel qual es regula la publicitat de medicaments destinada al públic

2 remisiones internas, 0 no resuelven. -/
theorem «R20120315A».remisiones : bienFormada «R20120315A» = true ∧ fallos «R20120315A» = [] := by
  decide +kernel

end AdLaw.Normas
