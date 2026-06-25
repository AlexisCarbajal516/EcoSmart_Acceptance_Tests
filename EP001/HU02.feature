Feature: Consulta de consumo por activo crítico

  Scenario: Consultar el consumo de un activo crítico
    Given que el administrador se encuentra en el módulo de activos críticos
    And existen activos críticos registrados
    When selecciona un activo crítico
    Then el sistema muestra el consumo energético del activo
    And muestra el área a la que pertenece