Feature: User Operations

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def userJson = { "id": 0, "username": "testuser", "firstName": "Test", "lastName": "User", "email": "test@example.com", "password": "password", "phone": "1234567890", "userStatus": 0 }

  Scenario Outline: Create user
    Given path <endpoint>
    And request <requestBody>
    When method post
    Then status 200

    Examples:
      | endpoint          | requestBody |
      | 'user'            | userJson    |
      | 'user/createWithList' | [userJson] |
      | 'user/createWithArray'| [userJson]|

  Scenario Outline: Get user by name
    Given path 'user', '<username>'
    When method get
    Then status <status>

    Examples:
      | username       | status |
      | testuser       | 200    |
      | invalid@invalid| 400    |
      | nonexistent    | 404    |

  Scenario Outline: Logs user into the system
    Given path 'user', 'login'
    And param username = '<username>'
    And param password = '<password>'
    When method get
    Then status <status>

    Examples:
      | username | password | status |
      | testuser | password | 200    |
      | invalid  | invalid  | 400    |

  Scenario: Logs out current logged in user session
    Given path 'user', 'logout'
    When method get
    Then status 200

  Scenario Outline: Updated user
    Given path 'user', '<username>'
    And request <requestBody>
    When method put
    Then status <status>

    Examples:
      | username   | requestBody | status |
      | testuser   | userJson    | 200    |
      | testuser   | {}          | 400    |
      | nonexistent| userJson    | 404    |

  Scenario Outline: Delete user
    Given path 'user', '<username>'
    When method delete
    Then status <status>

    Examples:
      | username       | status |
      | testuser       | 200    |
      | invalid@invalid| 400    |
      | nonexistent    | 404    |
