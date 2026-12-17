import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’1 de setembre del 2021, dels tipus i significat dels senyals i de les ordres dels agents encarregats de la vigilància i la disciplina del trànsit (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210901D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩]
  citas := []

/-- Reglament, de l’1 de setembre del 2021, dels tipus i significat dels senyals i de les ordres dels agents encarregats de la vigilància i la disciplina del trànsit

0 remisiones internas, 0 no resuelven. -/
theorem «R20210901D».remisiones : bienFormada «R20210901D» = true ∧ fallos «R20210901D» = [] := by
  decide +kernel

end AdLaw.Normas
