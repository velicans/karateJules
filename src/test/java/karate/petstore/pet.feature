Feature: Pet Operations

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header api_key = 'special-key'
    * def petJson = { "id": 0, "category": { "id": 0, "name": "category1" }, "name": "doggie", "photoUrls": [ "string" ], "tags": [ { "id": 0, "name": "tag1" } ], "status": "available" }

  Scenario: Add a new pet - Invalid input
    Given path 'pet'
    And request { "name": "" }
    When method post
    Then status 405

  Scenario: Update an existing pet - Invalid ID
    Given path 'pet'
    And request petJson
    When method put
    Then status 400

  Scenario: Update an existing pet - Pet not found
    Given path 'pet'
    * def petJson404 = petJson
    * eval petJson404.id = 99999
    And request petJson404
    When method put
    Then status 404

  Scenario: Update an existing pet - Validation exception
    Given path 'pet'
    And request { "id": 1, "name": "" }
    When method put
    Then status 405

  Scenario: Find pets by status - Bad request
    Given path 'pet', 'findByStatus'
    And param status = 'invalid'
    When method get
    Then status 400

  Scenario: Find pets by status
    Given path 'pet', 'findByStatus'
    And param status = 'available'
    When method get
    Then status 200

  Scenario: Find pets by tags - Invalid tag
    Given path 'pet', 'findByTags'
    And param tags = 'invalid'
    When method get
    Then status 400

  Scenario: Find pets by tags
    Given path 'pet', 'findByTags'
    And param tags = 'tag1'
    When method get
    Then status 200

  Scenario: Find pet by ID - Invalid ID
    Given path 'pet', 99999
    When method get
    Then status 400

  Scenario: Find pet by ID - Pet not found
    Given path 'pet', 1
    When method get
    Then status 404

  Scenario: Find pet by ID
    Given path 'pet', 1
    When method get
    Then status 200

  Scenario: Update pet with form data - Invalid input
    Given path 'pet', 1
    And form field name = ''
    When method post
    Then status 405

  Scenario: Update pet with form data
    Given path 'pet', 1
    And form field name = 'updatedName'
    When method post
    Then status 200

  Scenario: Delete pet - Invalid ID
    Given path 'pet', 'invalid'
    When method delete
    Then status 400

  Scenario: Delete pet - Pet not found
    Given path 'pet', 99999
    When method delete
    Then status 404

  Scenario: Delete pet
    Given path 'pet', 1
    When method delete
    Then status 200

  Scenario: Upload image for pet
    Given path 'pet', 1, 'uploadImage'
    And multipart file file = { read: 'classpath:sample.jpg' }
    When method post
    Then status 200
