Feature: Visualización del consumo energético en tiempo real

  Scenario: Visualizar correctamente el consumo energético
    Given que el administrador de infraestructura inició sesión en EcoSmart
    And existen datos energéticos enviados por los sensores
    When ingresa al dashboard energético
    Then el sistema muestra el consumo energético actualizado en tiempo real
    And muestra la fecha de la última lectura registrada
    And muestra la hora de la última lectura registrada