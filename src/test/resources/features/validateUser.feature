Feature: Validation de la structure d'un utilisateur

  Scenario: Vérifier la structure de l'utilisateur 1
    Given url 'https://jsonplaceholder.typicode.com/users/1'
    When method get
    Then status 200
    And match response contains read('classpath:expected-user.json')

