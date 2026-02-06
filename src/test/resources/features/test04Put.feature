Feature:Tester reponse API Bookin methode Put


  Scenario: Mettre à jour le totalprice d'une réservation
    Given url 'https://restful-booker.herokuapp.com/booking'
    And request
      """
      {
        "firstname": "Pierre",
        "lastname": "Martin",
        "totalprice": 150,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2024-05-01",
          "checkout": "2024-05-05"
        },
        "additionalneeds": "Petit déjeuner"
      }
      """
    When method post
    Then status 200
    And def bookingId = response.bookingid


    Given url 'https://restful-booker.herokuapp.com/booking/' + bookingId
    And request
      """
      {
        "firstname": "Pierre",
        "lastname": "Martin",
        "totalprice": 200,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2024-05-01",
          "checkout": "2024-05-05"
        },
        "additionalneeds": "Petit déjeuner"
      }
      """
    When method put
    Then status 200
    And match response.totalprice == 200
