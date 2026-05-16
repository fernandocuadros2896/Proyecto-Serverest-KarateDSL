Feature: GET Obtener usuarios por ID

  @ObtenerUsuariosID
  Scenario: Obtener Usuarios por ID
    * def idUsuario = '0uxuPY0cbmQhpEz1'
    * def responseEsperado =
      """

      {
        nome: '#string',
        email: '#string',
        password: '#string',
        administrador: 'true',
        _id: '#string'
      }

      """
    Given url baseURL
    And path 'usuarios',idUsuario
    When method GET
    Then status 200
    And match response == responseEsperado

  @ObtenerUsuariosIDNot
  Scenario: Obtener usuarios con ID que no existan
    Given url baseURL
    And path 'usuarios',2
    When method GET
    Then status 400
    And match response == { id: 'id deve ter exatamente 16 caracteres alfanuméricos'  }




