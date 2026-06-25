Feature: Consulta de historial de incidencias

  Scenario: Consultar incidencias registradas
    Given que existen incidencias registradas anteriormente
    When el administrador consulta el historial
    Then el sistema muestra las incidencias registradas
    And muestra fecha, área y estado de cada incidencia