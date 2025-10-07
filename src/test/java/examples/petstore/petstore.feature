Feature: Pruebas para los pedidos en la tienda de mascotas
  Background:
    * url 'https://petstore.swagger.io/v2/store/order'
    * def pedido = { "id": 1, "petId": 5, "quantity": 1, "status": "placed" }

  Scenario: Crear un nuevo pedido
    Given request pedido
    When method post
    Then status 200
    And print response

  Scenario: Consultar los pedidos
    Given path pedido.id
    When method get
    Then status 200
    And print response

  Scenario: Validar el pedido creado
    Given path pedido.id
    When method get
    Then status 200
    And match response.status == 'placed'
    And print response

  Scenario: Eliminar el pedido
    Given path pedido.id
    When method delete
    Then status 200
    And print response

  Scenario: Validar que el pedido fue eliminado
    Given path pedido.id
    When method get
    Then status 404
    And print response


