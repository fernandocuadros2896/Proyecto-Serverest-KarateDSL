Feature: POST registrar Usuario

  @RegistrarUsuarioOk
  Scenario: Registrar usuario correctamente
    * def generarUsuario = call read('classpath:utils/generadorUsuarios.js')

    Given url baseURL
    And path 'usuarios'
    And request generarUsuario
    When method POST
    Then status 201
    And match response ==
      """
      {
        message: 'Cadastro realizado com sucesso',
        _id: '#string'
      }
      """
  @RegistrarUsuarioRegistrado
  Scenario: Registrar usuario con correo ya registrado
    * def generarUsuario = call read('classpath:utils/generadorUsuarios.js')
    Given url baseURL
    And path 'usuarios'
    And request generarUsuario
    When method POST
    Then status 201

    Given url baseURL
    And path 'usuarios'
    And request generarUsuario
    When method POST
    Then status 400
    And match response ==
      """
      {
        message: 'Este email já está sendo usado'
      }
      """


