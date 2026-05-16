Feature: PUT Actualizar Usuario

  @ActualizarUsuarioID
  Scenario: Actualizar usuario con ID existente
    * def idUsuario = '0uxuPY0cbmQhpEz1'
    * def generarUsuario = call read('classpath:utils/generadorUsuarios.js')
    Given url baseURL
    And path 'usuarios',idUsuario
    And request generarUsuario
    When method PUT
    Then status 200
    And match response == { message: "Registro alterado com sucesso"}

  @ActualizarUsuarioIdNot
  Scenario: actualizar usuario con ID inexistente

    * def idUsuario = '1234567890abcdef'
    * def generarUsuario = call read('classpath:utils/generadorUsuarios.js')

    Given url baseURL
    And path 'usuarios', idUsuario
    And request generarUsuario
    When method PUT
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'