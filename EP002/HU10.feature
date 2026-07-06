Feature: Actualización del estado de incidencia

  Scenario: Actualizar el estado de una incidencia
    Given que existe una incidencia pendiente "<INC-901>"
    And el técnico posee permisos de actualización
    When modifica el estado de la incidencia a "<En Progreso>"
    And guarda los cambios
    Then el sistema registra el nuevo estado
    And actualiza el listado de incidencias reflejando el cambio a "<En Progreso>"

  Examples:
    | Incidencia | Estado      |
    | INC-901    | En Progreso |
    | INC-902    | Resuelta    |
    | INC-903    | Cancelada   |