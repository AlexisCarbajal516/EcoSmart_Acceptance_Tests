Feature: Visualización del consumo energético en tiempo real

  Scenario: Visualizar correctamente el consumo energético
    Given que el administrador de infraestructura inició sesión en EcoSmart
    And existen datos energéticos enviados por los sensores
    When ingresa al dashboard energético
    Then el sistema muestra el consumo energético actualizado en tiempo real de "<450 kWh>"
    And muestra la fecha de la última lectura registrada el día "<2026-07-06>"
    And muestra la hora de la última lectura registrada a las "<11:15 AM>"

  Examples:
    | Consumo | Fecha      | Hora     |
    | 450 kWh | 2026-07-06 | 11:15 AM |
    | 120 kWh | 2026-07-06 | 11:20 AM |
    | 850 kWh | 2026-07-06 | 11:22 AM |