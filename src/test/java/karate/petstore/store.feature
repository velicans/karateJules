Feature: Store Operations

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header api_key = 'special-key'
    * def orderJson = { "id": 0, "petId": 0, "quantity": 1, "shipDate": "2023-01-01T00:00:00.000Z", "status": "placed", "complete": false }

  Scenario: Get store inventory
    Given path 'store', 'inventory'
    When method get
    Then status 200

  Scenario Outline: Place an order for a pet
    Given path 'store', 'order'
    And request <requestBody>
    When method post
    Then status <status>

    Examples:
      | requestBody     | status |
      | { "petId": -1 } | 400    |
      | orderJson       | 200    |

  Scenario Outline: Find purchase order by ID
    Given path 'store', 'order', <orderId>
    When method get
    Then status <status>

    Examples:
      | orderId | status |
      | -1      | 400    |
      | 99999   | 404    |
      | 2       | 200    |

  Scenario Outline: Delete purchase order by ID
    Given path 'store', 'order', <orderId>
    When method delete
    Then status <status>

    Examples:
      | orderId | status |
      | -1      | 400    |
      | 99999   | 404    |
      | 3       | 200    |
