Feature: Actualización del estado de incidencia

  Scenario: Actualizar el estado de una incidencia
    Given que existe una incidencia pendiente
    And el técnico posee permisos de actualización
    When modifica el estado de la incidencia
    And guarda los cambios
    Then el sistema registra el nuevo estado
    And actualiza el listado de incidencias