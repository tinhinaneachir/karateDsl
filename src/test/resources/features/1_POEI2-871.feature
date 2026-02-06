Feature: Créer un post avec des données chargées depuis un fichier

	@POEI2-871
	Scenario: Créer un post avec des données chargées depuis un fichier
		Given url 'https://jsonplaceholder.typicode.com/posts'
		    And request read('classpath:new-post.json')
		    When method post
		    Then status 201
		
		    And match response contains read('classpath:new-post.json')
		    And match response.id != null
		
