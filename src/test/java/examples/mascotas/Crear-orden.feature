Feature:

  @ciclo @test
  Scenario: Crear una consulta
    # --- Crear la orden ---
    Given url 'https://petstore3.swagger.io/api/v3/store/order'
    And header Content-Type = 'application/json'
    And request
      """
      {
        "id": 25,
        "petId": 12,
        "quantity": 30,
        "shipDate": "2025-10-05T00:00:00.000Z",
        "status": "placed",
        "complete": true
      }
      """
    When method post
    Then status 200
    And print response
    * def orderId = response.id
