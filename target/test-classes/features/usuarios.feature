Feature: Gestión de Usuarios - API ServeRest

  Background:
    * url baseUrl
    * def DataGenerator = Java.type('helpers.DataGenerator')
    * def responseSchema = { "message": "#string", "_id": "#string" }
    * def listSchema = { "quantidade": "#number", "usuarios": "#[]" }
    * def userDetailSchema = { "nome": "#string", "email": "#string", "password": "#string", "administrador": "#string", "_id": "#string" }
    * def messageSchema = { "message": "#string" }

  Scenario: Registrar un nuevo usuario con datos válidos (POST)
    * def newUser = DataGenerator.getRandomUser()
    * path 'usuarios'
    * request newUser
    * method post
    * status 201
    * match response == responseSchema
    * match response.message contains 'sucesso'

  Scenario: Intentar registrar un usuario con email duplicado (Caso Negativo)
    * def newUser = DataGenerator.getRandomUser()
    # Primero aseguramos que el usuario existe
    * path 'usuarios'
    * request newUser
    * method post
    * status 201
    
    # Intentamos registrar el mismo email nuevamente
    * path 'usuarios'
    * request newUser
    * method post
    * status 400
    * match response == messageSchema
    * match response.message contains 'email já está sendo usado'

  Scenario: Intentar registrar un usuario con datos faltantes (Caso Negativo)
    * path 'usuarios'
    * request { nome: 'Panda Sin Datos', password: '123' }
    * method post
    * status 400
    * match response.email contains 'obrigatório'

  Scenario: Listar todos los usuarios registrados (GET)
    * path 'usuarios'
    * method get
    * status 200
    * match response == listSchema
    * match response.usuarios == '#[]'

  Scenario: Buscar un usuario específico por ID (GET)
    # Primero creamos uno para tener un ID válido
    * def newUser = DataGenerator.getRandomUser()
    * path 'usuarios'
    * request newUser
    * method post
    * status 201
    * def id = response._id
    
    # Ahora lo buscamos
    * path 'usuarios', id
    * method get
    * status 200
    * match response == userDetailSchema
    * match response._id == id
    * match response.nome == newUser.nome

  Scenario: Intentar buscar un usuario con ID inexistente (Caso Negativo)
    * path 'usuarios', '0000000000000000'
    * method get
    * status 400
    * match response == messageSchema
    * match response.message contains 'encontrado'

  Scenario: Actualizar la información de un usuario (PUT)
    # Primero creamos uno para tener un ID válido
    * def newUser = DataGenerator.getRandomUser()
    * path 'usuarios'
    * request newUser
    * method post
    * status 201
    * def id = response._id
    
    # Preparamos los datos de actualización
    * def updatedUser = DataGenerator.getRandomUser()
    * path 'usuarios', id
    * request updatedUser
    * method put
    * status 200
    * match response == messageSchema
    * match response.message contains 'sucesso'

    # Verificamos que se actualizó
    * path 'usuarios', id
    * method get
    * status 200
    * match response.nome == updatedUser.nome

  Scenario: Eliminar un usuario del sistema (DELETE)
    # Primero creamos uno para tener un ID válido
    * def newUser = DataGenerator.getRandomUser()
    * path 'usuarios'
    * request newUser
    * method post
    * status 201
    * def id = response._id
    
    # Procedemos a eliminarlo
    * path 'usuarios', id
    * method delete
    * status 200
    * match response == messageSchema
    * match response.message contains 'sucesso'

    # Verificamos que ya no existe (400 según ServeRest para "não encontrado")
    * path 'usuarios', id
    * method get
    * status 400
    * match response == messageSchema
