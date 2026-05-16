function fn() {

  var random = Math.floor(Math.random() * 99999);

  return {
    nome: 'Fernando',
    email: 'fer' + random + '@test.com',
    password: '123456',
    administrador: 'true'
  }
}