Feature: Importation du Json vers jira

  @tokenXray
  Scenario: test GET
    Given url 'https://xray.cloud.getxray.app/api/v1/authenticate'
    And header Content-Type = 'application/json'
    And request
    """
    {
      "client_id": "19B21B3A87A84FB187E8ED0C929260EA",
      "client_secret": "8f8d1ba97004498878ddc1f48835d9a997dea57056fe756891ffbd7e1ac68177"
    }
    """
    When method post
    Then status 200
    And def token = response.replaceAll('"', '')

    Given url 'https://xray.cloud.getxray.app/api/v1/import/execution/cucumber'
    And header Content-Type = 'application/json'
    And header Authorization = 'Bearer ' + token
    And def execJson = read('file:target/surefire-reports/features.1_POEI2-871.json')
    And request execJson
    When method post
    Then status 200
    And print "\n\n\n\n" + response.key +  "\n\n\n"