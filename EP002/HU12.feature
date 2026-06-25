Feature: Notificaciones en tiempo real

  Scenario: Recibir una alerta crítica oportunamente
    Given que el técnico posee conexión activa
    And el sistema genera una alerta crítica
    When consulta sus notificaciones
    Then el sistema entrega la alerta en menos de cinco segundos
    And muestra la hora de envío