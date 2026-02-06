Feature: Tester reponse API Bookin
  
  Scenario: test reponse Get OK
    
    Given url  'https://restful-booker.herokuapp.com/booking'
    When  method get
    Then status 200
    And match response != []
    