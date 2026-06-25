Feature: Seguridad de administración del sistema

  Scenario: Acceso seguro al módulo administrativo
    Given que el administrador del sistema inició sesión
    When accede al módulo de configuración
    Then el sistema valida sus credenciales
    And permite únicamente operaciones autorizadas

  Scenario: Bloqueo de acceso no autorizado
    Given que un usuario sin privilegios intenta acceder al módulo administrativo
    When solicita ingresar a las configuraciones del sistema
    Then el sistema deniega el acceso
    And registra el intento de acceso no autorizado