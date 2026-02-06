Feature:Tester reponse API Bookin methode Get validation


  Scenario: Vérifier que le firstname de la réservation 1 est Susan
    Given url 'https://restful-booker.herokuapp.com/booking/1'
    When method get
    Then status 200
    And match response.firstname == "Susan"
