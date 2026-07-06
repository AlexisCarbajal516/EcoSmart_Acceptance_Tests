Feature: Notificaciones en tiempo real

  Scenario: Recibir una alerta crítica oportunamente
    Given que el técnico posee conexión activa
    And el sistema genera una alerta crítica "<INC-999>"
    When consulta sus notificaciones
    Then el sistema entrega la alerta en menos de cinco segundos registrando un tiempo de "<3 segundos>"
    And muestra la hora de envío "<11:45 AM>"

  Examples:
    | Alerta  | Tiempo     | Hora_Envio |
    | INC-999 | 3 segundos | 11:45 AM   |
    | INC-998 | 2 segundos | 11:40 AM   |
    | INC-997 | 4 segundos | 11:30 AM   |