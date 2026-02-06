Feature: Générer un Token d'Authentification

  @token
  Scenario: POST /auth génère un token valide avec client credentials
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
