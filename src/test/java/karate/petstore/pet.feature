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

  Scenario Outline: Update an existing pet
    Given path 'pet'
    And request <request>
    When method put
    Then status <status>

    Examples:
      | request | status |
      | petJson | 400 |
      | "{ \"id\": 99999, \"name\": \"doggie\", \"photoUrls\": [\"string\"] }" | 404 |
      | "{ \"id\": 1, \"name\": \"\" }" | 405 |

  Scenario Outline: Find pets by status
    Given path 'pet', 'findByStatus'
    And param status = '<statusValue>'
    When method get
    Then status <expectedStatus>

    Examples:
      | statusValue | expectedStatus |
      | invalid     | 400            |
      | available   | 200            |

  Scenario Outline: Find pets by tags
    Given path 'pet', 'findByTags'
    And param tags = '<tagValue>'
    When method get
    Then status <expectedStatus>

    Examples:
      | tagValue | expectedStatus |
      | invalid  | 400            |
      | tag1     | 200            |

  Scenario Outline: Find pet by ID
    Given path 'pet', <petId>
    When method get
    Then status <expectedStatus>

    Examples:
      | petId    | expectedStatus |
      | 99999    | 400            |
      | 1        | 404            |
      | 2        | 200            |

  Scenario Outline: Update pet with form data
    Given path 'pet', 1
    And form field name = '<nameValue>'
    When method post
    Then status <expectedStatus>

    Examples:
      | nameValue   | expectedStatus |
      |             | 405            |
      | updatedName | 200            |

  Scenario Outline: Delete pet
    Given path 'pet', <petId>
    When method delete
    Then status <expectedStatus>

    Examples:
      | petId   | expectedStatus |
      | invalid | 400            |
      | 99999   | 404            |
      | 3       | 200            |

  Scenario: Upload image for pet
    Given path 'pet', 1, 'uploadImage'
    And multipart file file = { value: 'dummy content', filename: 'dummy.jpg' }
    When method post
    Then status 200
