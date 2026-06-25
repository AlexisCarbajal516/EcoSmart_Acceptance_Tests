Feature: Disponibilidad del dashboard energético

  Scenario: Acceso continuo al dashboard energético
    Given que la plataforma EcoSmart está operativa
    And el administrador posee acceso autorizado
    When accede al dashboard energético
    Then el sistema muestra la información energética disponible
    And permite consultar el consumo sin interrupciones