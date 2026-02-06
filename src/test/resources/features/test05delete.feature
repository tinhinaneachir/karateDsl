Feature:Tester reponse API Bookin methode delete

  Scenario: Supprimer une réservation

    Given url 'https://restful-booker.herokuapp.com/booking/booking/1'
    When method put
    Then status 200
    And def status = responseStatus
    And match status == 201 || status == 403
