Feature: Tester reponse API Bookin with id

Scenario: test api avec id
Given url 'https://restful-booker.herokuapp.com/booking/1'
When  method get
Then status 200
And match response contains { firstname: "#string", lastname: "#string", totalprice: "#number" }

