import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de declaració del Dia de la Constitució, del 8 d’octubre de 1998 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19981008B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩]
  citas := []

/-- Llei de declaració del Dia de la Constitució, del 8 d’octubre de 1998 (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L19981008B».remisiones : bienFormada «L19981008B» = true ∧ fallos «L19981008B» = [] := by
  decide +kernel

end AdLaw.Normas
