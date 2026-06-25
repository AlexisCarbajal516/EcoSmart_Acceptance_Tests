Feature: Visualización de ubicación de falla

  Scenario: Consultar ubicación exacta de una falla
    Given que existe una incidencia con ubicación registrada
    When el técnico abre el detalle de la incidencia
    Then el sistema muestra la ubicación de la falla
    And muestra el área afectada