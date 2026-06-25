Feature: Recepción de alertas de incidencias

  Scenario: Recibir una alerta crítica
    Given que el técnico de mantenimiento está registrado
    And el sistema detectó una incidencia crítica
    When revisa sus notificaciones
    Then el sistema muestra la alerta de incidencia
    And muestra el tipo de falla detectada