Feature: Consulta de consumo por activo crítico

  Scenario: Consultar el consumo de un activo crítico
    Given que el administrador se encuentra en el módulo de activos críticos
    And existen activos críticos registrados
    When selecciona un activo crítico "<Transformador A>"
    Then el sistema muestra el consumo energético del activo de "<320 kWh>"
    And muestra el área a la que pertenece "<Planta de Producción 1>"

  Examples:
    | Activo          | Consumo  | Área                    |
    | Transformador A | 320 kWh  | Planta de Producción 1  |
    | Servidor Principal | 150 kWh | Centro de Datos        |
    | Compresor Industrial | 480 kWh | Área de Logística     |