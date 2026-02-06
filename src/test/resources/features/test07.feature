Feature: Restful Booker - Générer un token d'authentification

  Scenario: Générer un token avec admin/password123
    Given url 'https://restful-booker.herokuapp.com/auth'
    And request
      """
      {
        "username": "admin",
        "password": "password123"
      }
      """
    When method post
    Then status 200
    And match response.token != null
    And match response.token == "#string"
    And def authToken = response.token

