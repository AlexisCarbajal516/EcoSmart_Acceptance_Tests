Feature: Detección de picos de consumo

  Scenario: Detectar un pico de consumo energético
    Given que existe un umbral de consumo configurado en "<500 kWh>"
    And se registra una lectura superior al umbral permitido de "<650 kWh>"
    When el administrador consulta el dashboard energético
    Then el sistema identifica un pico de consumo
    And muestra el activo o área asociada "<Línea de Ensamblaje B>"

  Examples:
    | Umbral  | Lectura  | Activo o Área          |
    | 500 kWh | 650 kWh  | Línea de Ensamblaje B  |
    | 200 kWh | 350 kWh  | Sistema de Ventilación |
    | 800 kWh | 950 kWh  | Caldera Central        |