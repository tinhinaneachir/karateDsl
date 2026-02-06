Feature:Tester reponse API Bookin methode Post

  Scenario: Créer une nouvelle réservation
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
    When  method post
    Then status 200
    And match response contains { bookingid: "#number", booking: { firstname: "#string", lastname: "#string" } }
