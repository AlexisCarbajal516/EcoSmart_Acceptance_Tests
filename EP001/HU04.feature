Feature: Detección de picos de consumo

  Scenario: Detectar un pico de consumo energético
    Given que existe un umbral de consumo configurado
    And se registra una lectura superior al umbral permitido
    When el administrador consulta el dashboard energético
    Then el sistema identifica un pico de consumo
    And muestra el activo o área asociada