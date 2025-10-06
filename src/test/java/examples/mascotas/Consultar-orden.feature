Feature:

  @consultarorden @test
  Scenario: Se crea la mascota llamada boby
    * call read('classpath:examples/mascotas/Crear-orden.feature@ciclo')
    Given url 'https://petstore3.swagger.io/api/v3/store/order'+orderId
    And header Content-Type = 'application/json'

    When method get
    Then status 200
    And print response