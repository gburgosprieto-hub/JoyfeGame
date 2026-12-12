1. Introduccion


JoyfeGame es un proyecto de la asignatura de Blockchain en el que se simula el funcionamiento de un videojuego. Los jugadores pueden registrarse, conseguir monedas JOY a cambio de ETH, comprar objetos y subir de nivel.

Para realizar el proyecto he utilizado Solidity, Remix, OpenZeppelin, MetaMask y la red de pruebas Sepolia.




2. COntratos


- JoyfeToken

Este contrato se encarga de gestionar la moneda del videojuego, llamada JOY. Es un token ERC-20 que los jugadores utilizan para comprar objetos y subir de nivel.

No todo el mundo puede crear monedas JOY. El administrador configura JoyfeGame como el unico contrato autorizado para crearlas. Si otro usuario lo intenta, la operacion falla.


- JoyfeWhitelist

Este contrato controla quien puede participar en el juego. Un jugador puede estar permitido, baneado o sin permiso.

El administrador y JoyfeGame pueden permitir y banear jugadores. Solo el administrador puede quitar un baneo. Despues de quitarlo, tiene que volver a dar permiso al jugador para que pueda jugar.


- JoyfeGame

Es el contrato principal del proyecto. Se encarga del registro de los jugadores, del cambio de ETH por JOY, de la tienda de objetos, del inventario y de la subida de nivel.

Cada jugador tiene un nick, una fecha de registro, un numero de objetos comprados y un nivel. Los objetos tienen un nombre, un precio, un stock y un estado que indica si estan disponibles.




3. Comunicacion entre contratos


Los tres contratos trabajan juntos. JoyfeGame consulta a JoyfeWhitelist para comprobar si un jugador puede jugar y utiliza JoyfeToken para crear las monedas JOY y cobrar los objetos o las subidas de nivel.

Antes de gastar JOY, el jugador tiene que utilizar la funcion "approve" para dar permiso a JoyfeGame para cobrar la cantidad correspondiente.




4. Funcionamiento del juego


Primero, el administrador tiene que dar permiso al jugador. Despues, el jugador puede registrarse utilizando un nick y empieza en el nivel 1.

Para conseguir monedas JOY, el jugador envia ETH mediante la funcion "swapEthForJoy". Por cada ETH recibe 1000 JOY.

El administrador puede crear objetos y activarlos o desactivarlos. Para probarlo he creado una Espada que cuesta 0,1 JOY y un Escudo que cuesta 0,2 JOY.

Cuando un jugador compra un objeto disponible, se le descuenta el precio, se reduce el stock y el objeto se añade a su inventario. Si la compra falla, no se realiza ninguno de estos cambios.




5. Retirada automatica d eETH


Cada vez que un jugador cambia ETH por JOY, el contrato comprueba cuanto ETH tiene acumulado usando la funcion la funcion "_checkWithdrawal()".

Si llega al limite establecido o lo supera, envia automaticamente todo el ETH al administrador. No hace falta que el administrador pulse ningun boton para retirarlo.

Para las pruebas he utilizado un limite de 0,001 ETH, porque conseguir ETH de prueba es mas complicado. En produccion, el limite seria de 10 ETH y se indicaria al desplegar el contrato.

Para comprobar que funciona, primero he enviado 0,0004 ETH y despues otros 0,0006 ETH. Al llegar al limite, el administrador ha recibido los 0,001 ETH y el saldo del contrato ha quedado a cero.

La retirada se realiza dentro de JoyfeGame. El archivo JavaScript solo sirve para enviar ETH y comprobar los resultados de la prueba.




6. Subida de nivel


Como funcionalidad adicional he añadido la posibilidad de subir de nivel utilizando las monedas JOY.

Cada subida cuesta 0,05 JOY. El jugador primero tiene que autorizar el pago y despues ejecutar "levelUp". Si tiene permiso, esta registrado y puede pagar, sube 1 nivel.

En las pruebas, el jugador neo ha pasado del nivel 1 al nivel 2 y su saldo ha bajado de 0,9 a 0,85 JOY.




7. Despliegue y pruebas


Primero he realizado las pruebas en Remix VM y despues he desplegado los tres contratos en Sepolia utilizando MetaMask. Los tres estan verificados en Etherscan.

He realizado pruebas de funcionamiento correcto y tambien de errores, por ejemplo, intentar crear monedas sin permiso o registrar a un jugador banneado.

En "DATOS.md" estan las direcciones de los contratos y los hashes de las transacciones, en la carpeta "Evidencias" estan las capturas.

En "Pruebas" esta el script "pruebaSwap.js". Para el primer intercambio he utilizado 400000000000000 wei y para el segundo 600000000000000 wei.