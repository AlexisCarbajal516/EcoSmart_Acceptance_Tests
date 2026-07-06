Feature: Protección de reportes

  Scenario: Acceso autorizado a reportes
    Given que el gestor de sostenibilidad inició sesión
    And posee permisos para consultar reportes
    When accede al módulo de reportes
    Then el sistema permite visualizar los reportes de tipo "<Consumo Mensual>"
    And permite exportarlos en formato "<PDF>"

  Examples:
    | Tipo_Reporte     | Formato |
    | Consumo Mensual  | PDF     |
    | Emisiones CO2    | Excel   |

  Scenario: Acceso no autorizado a reportes
    Given que un usuario autenticado con el rol "<Operador>" no posee permisos para consultar reportes
    When intenta acceder al módulo de reportes
    Then el sistema deniega el acceso mostrando el mensaje "<Acceso Denegado>"
    And registra el intento no autorizado

  Examples:
    | Rol      | Mensaje         |
    | Operador | Acceso Denegado |
    | Técnico  | Acceso Denegado |