import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 10 de juny del 2020, regulador del permís retribuït extraordinari per absència laboral per tenir cura dels fills a càrrec durant el període d’emergència sanitària causada per la pandèmia del SARS-CoV-2 (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200610A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨1, 4194304000, none, false⟩,
    ⟨2, 4194304000, none, false⟩]

/-- Reglament, del 10 de juny del 2020, regulador del permís retribuït extraordinari per absència laboral per tenir cura dels fills a càrrec durant el període d’emergència sanitària causada per la pandèmia del SARS-CoV-2

3 remisiones internas, 0 no resuelven. -/
theorem «R20200610A».remisiones : bienFormada «R20200610A» = true ∧ fallos «R20200610A» = [] := by
  decide +kernel

end AdLaw.Normas
