Feature: Recepción de alertas de incidencias

  Scenario: Recibir una alerta crítica
    Given que el técnico de mantenimiento está registrado con el código "<T-204>"
    And el sistema detectó una incidencia crítica
    When revisa sus notificaciones
    Then el sistema muestra la alerta de incidencia "<INC-901>"
    And muestra el tipo de falla detectada "<Sobrecarga Eléctrica>"

  Examples:
    | Código Tecnico | Alerta   | Tipo de Falla        |
    | T-204          | INC-901  | Sobrecarga Eléctrica |
    | T-102          | INC-902  | Fuga de Refrigerante |
    | T-305          | INC-903  | Parada de Emergencia |