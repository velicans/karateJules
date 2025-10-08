Feature: Store Inventory

  Background:
    * url 'https://petstore.swagger.io/v2'

  Scenario: Get store inventory
    Given path 'store', 'inventory'
    When method get
    Then status 200