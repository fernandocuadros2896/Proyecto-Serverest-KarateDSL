Feature: DELETE Eliminar Usuario

  @EliminarUsuarioID
  Scenario: Eliminar usuario correctamente
    * def usuario = call read('classpath:utils/generadorUsuarios.js')

    Given url baseURL
    And path 'usuarios'
    And request usuario
    When method POST
    Then status 201

    * def idUsuario = response._id

    Given url baseURL
    And path 'usuarios', idUsuario
    When method DELETE
    Then status 200
    And match response.message == 'Registro excluído com sucesso'


  @EliminarUsuarioCarrito
  Scenario: Intentar eliminar usuario con carrito
    * def idUsuario = '0uxuPY0cbmQhpEz1'
    Given url baseURL
    And path 'usuarios', idUsuario
    When method DELETE
    Then status 400
    And match response.message == 'Não é permitido excluir usuário com carrinho cadastrado'