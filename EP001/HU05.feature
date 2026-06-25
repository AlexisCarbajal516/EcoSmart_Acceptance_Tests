Feature: Consulta de historial energético

  Scenario: Consultar historial de lecturas energéticas
    Given que existen lecturas energéticas registradas
    When el administrador consulta el historial energético
    Then el sistema muestra las lecturas ordenadas por fecha y hora
    And muestra el valor de consumo de cada lectura