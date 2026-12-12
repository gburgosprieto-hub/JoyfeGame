# Datos del despliegue

- **Red testnet:** Sepolia
- **Chain ID:** 11155111
- **EOA del despliegue (owner):** `0x1354143f80b872b8f572ffc45458c6c6f24c739f`
- **Compilador:** Solidity 0.8.31+commit.fd3a2265
- **EVM:** Osaka
- **Optimizador:** activado, 200 runs
- **OpenZeppelin Contracts:** 5.4.0

| Contrato | Address | Verificado (enlace) |
|---|---|---|
| JoyfeToken | `0x7A66c6a0bB04Ac1bB6590cded3ddeF734D7Fb730` | [Código en Etherscan](https://sepolia.etherscan.io/address/0x7A66c6a0bB04Ac1bB6590cded3ddeF734D7Fb730#code) |
| JoyfeWhitelist | `0x0bE2be61B37Ad64C4964f04cf5D48Fb87225fD4f` | [Código en Etherscan](https://sepolia.etherscan.io/address/0x0bE2be61B37Ad64C4964f04cf5D48Fb87225fD4f#code) |
| JoyfeGame | `0xfd6b4F3e3FAC0571F06a18A9261F4c4C1a71a8c0` | [Código en Etherscan](https://sepolia.etherscan.io/address/0xfd6b4F3e3FAC0571F06a18A9261F4c4C1a71a8c0#code) |

## Cuentas de prueba

| Cuenta | Dirección pública |
|---|---|
| Owner | `0x1354143f80b872b8f572ffc45458c6c6f24c739f` |
| neo | `0x5c49a485bd40689df621ba255bcba244ac1aa58a` |
| ghost | `0xD9EB287Ea620C8E75D1c775D807804e08F107BE7` |

## Configuración y despliegue

| Operación | TX hash |
|---|---|
| Despliegue JoyfeToken | [`0x39196294628dab7d097d6509b0e019aed17cc735a2334e71b0f25439a7ecfe9e`](https://sepolia.etherscan.io/tx/0x39196294628dab7d097d6509b0e019aed17cc735a2334e71b0f25439a7ecfe9e) |
| Despliegue JoyfeWhitelist | [`0x16c0dcf21d8005166c7586c7ca377d17eda4deb41e3ee46336c9b32717c39146`](https://sepolia.etherscan.io/tx/0x16c0dcf21d8005166c7586c7ca377d17eda4deb41e3ee46336c9b32717c39146) |
| Despliegue JoyfeGame | [`0x17aa19e5b40440f0655cf1ae7ca6b2318428ec10b00d42ddf856d5f5689e2ee1`](https://sepolia.etherscan.io/tx/0x17aa19e5b40440f0655cf1ae7ca6b2318428ec10b00d42ddf856d5f5689e2ee1) |
| JoyfeToken.setMinter(JoyfeGame) | [`0xf0d27726acb228ec184432b085b4e7fcc62dee390f707c83d1d5b91e43b8432c`](https://sepolia.etherscan.io/tx/0xf0d27726acb228ec184432b085b4e7fcc62dee390f707c83d1d5b91e43b8432c) |
| JoyfeWhitelist.setGame(JoyfeGame) | [`0x0173bca91efc30fa89936906e5a663dfc1510b57d4fad174b4ccbfb05b3de89e`](https://sepolia.etherscan.io/tx/0x0173bca91efc30fa89936906e5a663dfc1510b57d4fad174b4ccbfb05b3de89e) |

## Pruebas funcionales

| Requisito | Prueba realizada | TX hash |
|---|---|---|
| F-1 | Mint desde neo sin autorización (fallida) | [`0x8d7542dd2a836b874ac6c578897f487aac0dae27fe4e7c2d1113b462a46f4735`](https://sepolia.etherscan.io/tx/0x8d7542dd2a836b874ac6c578897f487aac0dae27fe4e7c2d1113b462a46f4735) |
| F-2 | JoyfeWhitelist.allowPlayer(ghost) | [`0x7d1835128b352bdba514474582972a27cfda706adcc5bb7c9b41e3ddfa17d831`](https://sepolia.etherscan.io/tx/0x7d1835128b352bdba514474582972a27cfda706adcc5bb7c9b41e3ddfa17d831) |
| F-2 | JoyfeWhitelist.banPlayer(ghost) | [`0x3bca23ddf9677d014c4cacf076a0d0c5de1f3351b559f8e9d8aae4b000447b0a`](https://sepolia.etherscan.io/tx/0x3bca23ddf9677d014c4cacf076a0d0c5de1f3351b559f8e9d8aae4b000447b0a) |
| F-3 | JoyfeGame.allowPlayer(neo) | [`0x23884d98a7e8aeb03b1a760e7121f2325ff2950a3d1da3579ed750489447322f`](https://sepolia.etherscan.io/tx/0x23884d98a7e8aeb03b1a760e7121f2325ff2950a3d1da3579ed750489447322f) |
| F-3 | JoyfeGame.banPlayer(ghost) | [`0x9066aec5647ae834823b0fa33af632c6d6784ca521afd20bcccf6237fa6679c4`](https://sepolia.etherscan.io/tx/0x9066aec5647ae834823b0fa33af632c6d6784ca521afd20bcccf6237fa6679c4) |
| F-4 | Registro correcto de neo | [`0x6ecb946d8e58573dabdbda1b23d650a1051f5b4ab89f0ee71a2b8198cf1ceb03`](https://sepolia.etherscan.io/tx/0x6ecb946d8e58573dabdbda1b23d650a1051f5b4ab89f0ee71a2b8198cf1ceb03) |
| F-4 | Registro de ghost baneado (fallida) | [`0x870c2f3866d5bc9773364726d3d6b8637bf45b380a82f6f5851153774beafc7a`](https://sepolia.etherscan.io/tx/0x870c2f3866d5bc9773364726d3d6b8637bf45b380a82f6f5851153774beafc7a) |
| F-4 | Registro de ghost sin permiso (fallida) | [`0xfc765a01c44f5ef299472c4dd4644b9b7fa3f4bf45c5f0938167cf2a8e970547`](https://sepolia.etherscan.io/tx/0xfc765a01c44f5ef299472c4dd4644b9b7fa3f4bf45c5f0938167cf2a8e970547) |
| F-5 | Primer swap: 0,0004 ETH → 0,4 JOY | [`0x7591db1d0825f49a17ed3532170acaa5b80337cc116978bb470371e4c88cd4d4`](https://sepolia.etherscan.io/tx/0x7591db1d0825f49a17ed3532170acaa5b80337cc116978bb470371e4c88cd4d4) |
| F-6 | Crear Espada (ID 0) | [`0x7b634d90c98e19b1f63e6353e6dd58a7af85292b5bdf87963c86cb9a7329f0a8`](https://sepolia.etherscan.io/tx/0x7b634d90c98e19b1f63e6353e6dd58a7af85292b5bdf87963c86cb9a7329f0a8) |
| F-6 | Crear Escudo (ID 1) | [`0x33151c9ad0a663d5d356c95138756dea605a7b1ff91c9f1edc4acb7502f970b2`](https://sepolia.etherscan.io/tx/0x33151c9ad0a663d5d356c95138756dea605a7b1ff91c9f1edc4acb7502f970b2) |
| F-6 | Desactivar Espada | [`0x19a93706cb390f5aa2c1ee2dbf22074ab1c0fa1b6afd9af740e26cd1b5ab8f28`](https://sepolia.etherscan.io/tx/0x19a93706cb390f5aa2c1ee2dbf22074ab1c0fa1b6afd9af740e26cd1b5ab8f28) |
| F-6 | Reactivar Espada | [`0x5cf650f11cb68569510b8e246469f28b91db266c4a2c3b156e5737c531730253`](https://sepolia.etherscan.io/tx/0x5cf650f11cb68569510b8e246469f28b91db266c4a2c3b156e5737c531730253) |
| F-7 | approve: 0,1 JOY | [`0xa731559233a600b77932e114f4a91a8bbeb79b768ce3802f315ac783792041da`](https://sepolia.etherscan.io/tx/0xa731559233a600b77932e114f4a91a8bbeb79b768ce3802f315ac783792041da) |
| F-7 | buyItem(0): compra Espada | [`0xff946b549de6fb2a46c547ee4b71f30aab521661aa78a5e6314be7fd7712e96b`](https://sepolia.etherscan.io/tx/0xff946b549de6fb2a46c547ee4b71f30aab521661aa78a5e6314be7fd7712e96b) |
| F-8 | Consultas getPlayer(neo) y getInventory(neo) | Consultas `view`, sin TX propia. Referencias: [registro](https://sepolia.etherscan.io/tx/0x6ecb946d8e58573dabdbda1b23d650a1051f5b4ab89f0ee71a2b8198cf1ceb03) y [compra](https://sepolia.etherscan.io/tx/0xff946b549de6fb2a46c547ee4b71f30aab521661aa78a5e6314be7fd7712e96b) |
| F-9 | Segundo swap: 0,0006 ETH; retirada automática de 0,001 ETH | [`0x9877e3b7d6900f978eba2f7ef55435d26459301d1d2eb35bc147a35017d66af3`](https://sepolia.etherscan.io/tx/0x9877e3b7d6900f978eba2f7ef55435d26459301d1d2eb35bc147a35017d66af3) |
| F-10 | approve: 0,05 JOY | [`0xa1427fce067934a05832dfabc5224d599624587e1315151c5532b25f55b1fb98`](https://sepolia.etherscan.io/tx/0xa1427fce067934a05832dfabc5224d599624587e1315151c5532b25f55b1fb98) |
| F-10 | levelUp: nivel 1 → 2 | [`0xcfd7e2fa109379d0727138d99c74b3be0ebf0bec5490e62fc71d2fb0af61d551`](https://sepolia.etherscan.io/tx/0xcfd7e2fa109379d0727138d99c74b3be0ebf0bec5490e62fc71d2fb0af61d551) |

Las consultas de estado (`isAllowed`, `isBanned`, `balanceOf`, `totalSupply`, `getItem`, `getItemCount`, `getEthBalance`, `getPlayer`, `getInventory`, `getLevel` y `allowance`) se realizan mediante llamadas de lectura y no generan hashes propios. Las evidencias de las consultas se incluyen en `Evidencias/` con el prefijo del requisito correspondiente.

## Parámetros de las pruebas

| Parámetro | Valor |
|---|---|
| Tipo de cambio | 1 ETH = 1000 JOY |
| Decimales JOY | 18 |
| Umbral de retirada en Sepolia | 0,001 ETH (1000000000000000 wei) |
| Umbral previsto para producción (según enunciado) | 10 ETH |
| Coste de subida de nivel | 0,05 JOY (50000000000000000 unidades mínimas) |
| Primer swap | 0,0004 ETH |
| Segundo swap | 0,0006 ETH |
| Retirada automática | 0,001 ETH |

## Estado final esperado tras las pruebas

| Concepto | Valor |
|---|---|
| Saldo ETH de JoyfeGame | 0 ETH |
| Emisión total de JOY | 1 JOY |
| Saldo JOY de neo | 0,85 JOY |
| Saldo JOY de JoyfeGame | 0,15 JOY |
| Nivel de neo | 2 |
| Inventario de neo | [0] (Espada) |
| Stock Espada / Escudo | 1 / 1 |


