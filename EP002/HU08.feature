Feature: Visualización de ubicación de falla

  Scenario: Consultar ubicación exacta de una falla
    Given que existe una incidencia con ubicación registrada
    When el técnico abre el detalle de la incidencia "<INC-901>"
    Then el sistema muestra la ubicación de la falla en las coordenadas "<Piso 2 - Pasillo C>"
    And muestra el área afectada "<Zona de Servidores>"

  Examples:
    | Incidencia | Ubicación          | Área Afectada        |
    | INC-901    | Piso 2 - Pasillo C | Zona de Servidores   |
    | INC-902    | Planta Baja - Sótano| Cuarto de Máquinas   |
    | INC-903    | Bloque B - Techo   | Extractores de Aire  |