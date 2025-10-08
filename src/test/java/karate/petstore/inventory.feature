Feature: Store Inventory

  Scenario: Get store inventory
    Given url 'https://petstore.swagger.io/v2/store/inventory'
    When method get
    Then status 200