Feature: GET USUARIOS

  @ListarUsuarios
  Scenario: Listar todos los usuarios
    Given url baseURL
    And path 'usuarios'
    When method GET
    Then status 200
    And match response.usuarios == '#[]'
    And match response.quantidade == '#number'
    And match response.usuarios[0].administrador == 'true'




