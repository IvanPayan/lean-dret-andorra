import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 9 de desembre del 2021, del permís retribuït per absència laboral per tenir cura de menors o persones amb discapacitat a càrrec durant el període de mesures excepcionals i urgents per la situació d’emergència sanitària causada per la pandèmia del SARS-CoV-2 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20211209A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 4194304000, none, false⟩]

/-- Reglament, del 9 de desembre del 2021, del permís retribuït per absència laboral per tenir cura de menors o persones amb discapacitat a càrrec durant el període de mesures excepcionals i urgents per la situació d’emergència sanitària causada per la pandèmia del SARS-CoV-2 (Text refós sense caràcter oficial)

2 remisiones internas, 0 no resuelven. -/
theorem «R20211209A».remisiones : bienFormada «R20211209A» = true ∧ fallos «R20211209A» = [] := by
  decide +kernel

end AdLaw.Normas
