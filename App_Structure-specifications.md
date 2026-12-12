## 1 - Login:

### Elementos para iniciar sesión:

- Campo de correo electrónico.
- Botón de inicio de sesión.
- Modal o interfaz para pedir contraseña de inicio de sesión.



### Elementos para recuperar contraseña:

- Olvidé mi contraseña.



### Elementos para registrarse:

- Botón: Regístrate / Registra tu empresa



### Elementos del modal o interfaz para pedir contraseña:

- Campo de contraseña.

Una vez que se introduzca el correo para iniciar sesión, antes de presentar este modal o ventana, este debe validar que el correo suministrado por el usuario pertenezca a algún usuario de algún tenant del sistema que tenga dicho correo electrónico registrado como método de inicio de sesión para cualquier tenant. Esto tiene la finalidad de obtener los tenants en los que puede iniciar sesión, donde existen tres situaciones distintas:

1. El correo que usa el usuario para iniciar sesión está registrado como mecanismo de inicio de sesión de un usuario en un solo tenant.
2. El correo que usa el usuario para iniciar sesión no se encuentra registrado como mecanismo de inicio de sesión de un usuario en algún tenant. Es decir, nadie puede iniciar sesión con ese correo.
3. El correo que usa el usuario para iniciar sesión no se encuentra registrado como mecanismo de inicio de sesión de un usuario en más de un tenant.

Ante las tres situaciones mencionadas, te presento cómo deben manejarse:

1. Si el correo electrónico no se encuentra registrado como mecanismo de inicio de sesión para ningún usuario, entonces, simplemente muestra el campo de contraseña para que el usuario indique una contraseña e intente iniciar sesión. Como el correo no se encuentra registrado, una vez que intente iniciar sesión y le llegue la petición de inicio de sesión al servidor, el servidor detectará que no existe el correo, por lo que, al responder, el mensaje que debe visualizar el usuario debe ser algo como "Usuario o contraseña incorrectos". El punto es que el usuario no sepa si fue la contraseña o el correo electrónico lo que introdujo mal.
2. Si el correo electrónico está registrado como mecanismo de inicio de sesión de un usuario para un solo tenant, entonces se le mostrará el campo de contraseña para que la introduzca. Una vez que se realice la petición de inicio de sesión, entonces el servidor iniciará sesión con el único tenant para el cual está registrado ese correo electrónico como mecanismo de inicio de sesión, pues, la petición enviará el ID del tenant junto con el correo electrónico y la contraseña. El servidor solo iniciará sesión mientras que la contraseña sea la correcta.
3. Si el correo electrónico está registrado como mecanismo de inicio de sesión en más de un tenant, para un usuario por cada uno, entonces se mostrará un selector de tenants para los cuales el usuario seleccionará el tenant sobre el cual quiere iniciar sesión. Una vez seleccionado el tenant (será requerido), entonces el usuario deberá ingresar la contraseña correspondiente al mecanismo de inicio de  sesión del tenant con el cual intenta iniciar sesión.




- Campo de contraseña.

