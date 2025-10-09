Feature: User Operations

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def userJson = { "id": 0, "username": "testuser", "firstName": "Test", "lastName": "User", "email": "test@example.com", "password": "password", "phone": "1234567890", "userStatus": 0 }

  Scenario: Create user
    Given path 'user'
    And request userJson
    When method post
    Then status 200

  Scenario: Create user with list
    Given path 'user', 'createWithList'
    And request [ userJson ]
    When method post
    Then status 200

  Scenario: Create user with array
    Given path 'user', 'createWithArray'
    And request [ userJson ]
    When method post
    Then status 200

  Scenario: Get user by name
    Given path 'user', 'testuser'
    When method get
    Then status 200

  Scenario: Get user by name - Invalid username
    Given path 'user', 'invalid@invalid'
    When method get
    Then status 400

  Scenario: Get user by name - User not found
    Given path 'user', 'nonexistent'
    When method get
    Then status 404

  Scenario: Logs user into the system
    Given path 'user', 'login'
    And param username = 'testuser'
    And param password = 'password'
    When method get
    Then status 200

  Scenario: Logs user into the system - Invalid username/password
    Given path 'user', 'login'
    And param username = 'invalid'
    And param password = 'invalid'
    When method get
    Then status 400

  Scenario: Logs out current logged in user session
    Given path 'user', 'logout'
    When method get
    Then status 200

  Scenario: Updated user
    Given path 'user', 'testuser'
    And request userJson
    When method put
    Then status 200

  Scenario: Updated user - Invalid user supplied
    Given path 'user', 'testuser'
    And request { }
    When method put
    Then status 400

  Scenario: Updated user - User not found
    Given path 'user', 'nonexistent'
    And request userJson
    When method put
    Then status 404

  Scenario: Delete user
    Given path 'user', 'testuser'
    When method delete
    Then status 200

  Scenario: Delete user - Invalid username
    Given path 'user', 'invalid@invalid'
    When method delete
    Then status 400

  Scenario: Delete user - User not found
    Given path 'user', 'nonexistent'
    When method delete
    Then status 404
