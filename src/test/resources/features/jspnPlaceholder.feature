Feature: Test API JSONPlaceholder

  Scenario: Vérifier le post avec l'id 1
    Given url  'https://jsonplaceholder.typicode.com/posts/1'
    When method GET
    Then status 200

    And match response.title == 'sunt aut facere repellat provident occaecati excepturi optio reprehenderit'
    And match response.userId == 1

