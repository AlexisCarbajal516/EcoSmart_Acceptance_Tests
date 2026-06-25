Feature: Protección de reportes

  Scenario: Acceso autorizado a reportes
    Given que el gestor de sostenibilidad inició sesión
    And posee permisos para consultar reportes
    When accede al módulo de reportes
    Then el sistema permite visualizar los reportes
    And permite exportarlos

  Scenario: Acceso no autorizado a reportes
    Given que un usuario autenticado no posee permisos para consultar reportes
    When intenta acceder al módulo de reportes
    Then el sistema deniega el acceso
    And registra el intento no autorizado