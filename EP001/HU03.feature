Feature: Comparación de consumo por periodo

  Scenario: Comparar consumo energético entre dos periodos
    Given que existen datos históricos de consumo
    When el administrador selecciona dos periodos de tiempo
    Then el sistema muestra la comparación entre ambos periodos
    And indica si el consumo aumentó o disminuyó