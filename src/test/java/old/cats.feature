@cats
Feature: cats

  Background:
    * url "https://petstore.swagger.io/v2"
    * configure logPrettyRequest = true
    * configure logPrettyResponse = true

  Scenario: create and retrieve a cat
    # create a new cat
    Given path 'cats'
    And request { name: 'Billie' }
    When method post
    Then status 200
    And match response == { id: '#number', name: 'Billie' }
