Feature: Store Operations

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header api_key = 'special-key'
    * def orderJson = { "id": 0, "petId": 0, "quantity": 1, "shipDate": "2023-01-01T00:00:00.000Z", "status": "placed", "complete": false }

  Scenario: Get store inventory
    Given path 'store', 'inventory'
    When method get
    Then status 200

  Scenario: Place an order for a pet - Invalid order
    Given path 'store', 'order'
    And request { "petId": -1 }
    When method post
    Then status 400

  Scenario: Place an order for a pet
    Given path 'store', 'order'
    And request orderJson
    When method post
    Then status 200

  Scenario: Find purchase order by ID - Invalid ID
    Given path 'store', 'order', -1
    When method get
    Then status 400

  Scenario: Find purchase order by ID - Order not found
    Given path 'store', 'order', 99999
    When method get
    Then status 404

  Scenario: Find purchase order by ID
    Given path 'store', 'order', 1
    When method get
    Then status 200

  Scenario: Delete purchase order by ID - Invalid ID
    Given path 'store', 'order', -1
    When method delete
    Then status 400

  Scenario: Delete purchase order by ID - Order not found
    Given path 'store', 'order', 99999
    When method delete
    Then status 404

  Scenario: Delete purchase order by ID
    Given path 'store', 'order', 1
    When method delete
    Then status 200
