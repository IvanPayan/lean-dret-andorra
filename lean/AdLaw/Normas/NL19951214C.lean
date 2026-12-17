import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei qualificada reguladora del procediment de control previ de constitucionalitat dels acords internacionals a què es refereix l’article 64.2 de la Constitució i de modificació de l’article 62 de la Llei qualificada del Tribunal Constitucional, del 14 de desembre de 1995 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19951214C» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], true, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩]

/-- Llei qualificada reguladora del procediment de control previ de constitucionalitat dels acords internacionals a què es refereix l’article 64.2 de la Constitució i de modificació de l’article 62 de la Llei qualificada del Tribunal Constitucional, del 14 de desembre de 1995 (Text refós sense caràcter oficial)

1 remisiones internas, 0 no resuelven. -/
theorem «L19951214C».remisiones : bienFormada «L19951214C» = true ∧ fallos «L19951214C» = [] := by
  decide +kernel

end AdLaw.Normas
