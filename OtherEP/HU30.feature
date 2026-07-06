Feature: Seguridad de administración del sistema

  Scenario: Acceso seguro al módulo administrativo
    Given que el administrador del sistema inició sesión con el usuario "<admin_principal>"
    When accede al módulo de configuración
    Then el sistema valida sus credenciales con estado "<Exitoso>"
    And permite únicamente operaciones autorizadas

  Examples:
    | Usuario         | Estado   |
    | admin_principal | Exitoso  |
    | admin_soporte   | Exitoso  |

  Scenario: Bloqueo de acceso no autorizado
    Given que un usuario sin privilegios intenta acceder al módulo administrativo con el usuario "<invitado123>"
    When solicita ingresar a las configuraciones del sistema
    Then el sistema deniega el acceso lanzando el código de error "<ERR-403>"
    And registra el intento de acceso no autorizado

  Examples:
    | Usuario     | Código del Error |
    | invitado123 | ERR-403          |
    | tecnico_aux | ERR-403          |