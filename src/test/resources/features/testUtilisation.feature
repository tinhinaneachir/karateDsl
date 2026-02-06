Feature: Création d'un post via l'API JSONPlaceholder

  Scenario: Créer un nouveau post
    Given url 'https://jsonplaceholder.typicode.com/posts'
    And request
    """
    {
      "userId": 1,
      "title": "test",
      "body": "Contenu du test"
    }
    """
    When method post
    Then status 201

    And match response.id != null
    And match response.userId == 1
    And match response.title == 'test'
    And match response.body == 'Contenu du test'
