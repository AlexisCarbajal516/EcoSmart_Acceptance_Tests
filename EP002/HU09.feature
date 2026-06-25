Feature: Priorización de incidencias

  Scenario: Visualizar prioridades de incidencias
    Given que existen incidencias registradas
    And el sistema cuenta con información de impacto operativo
    When el técnico revisa las incidencias
    Then el sistema muestra prioridad alta, media o baja
    And ordena las incidencias según prioridad