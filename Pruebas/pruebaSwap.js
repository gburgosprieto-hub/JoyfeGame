(async () => {
    try {
        const gameAddress = "0xfd6b4F3e3FAC0571F06a18A9261F4c4C1a71a8c0";
        const player = "0x5c49a485bd40689df621ba255bcba244ac1aa58a";
        const owner = "0x1354143f80b872b8f572ffc45458c6c6f24c739f";
        const amount = "600000000000000";

        const chainId = await web3.eth.getChainId();

        if (BigInt(chainId) !== 11155111n) {
            throw new Error("La red no es Sepolia");
        }

        const accounts = await web3.eth.getAccounts();

        if (!accounts.some(account =>
            account.toLowerCase() === player.toLowerCase()
        )) {
            throw new Error("Conecta la cuenta neo de MetaMask");
        }

        const gameBefore =
            await web3.eth.getBalance(gameAddress);
        const ownerBefore =
            await web3.eth.getBalance(owner);

        console.log("Saldo Game antes:",
            gameBefore.toString());
        console.log("ETH enviados (wei):", amount);

        const result = await web3.eth.sendTransaction({
            from: player,
            to: gameAddress,
            data: "0x82816154",
            value: amount
        });

        console.log("TX Hash:", result.transactionHash);

        if (BigInt(result.status) !== 1n) {
            throw new Error("Transaccion revertida");
        }

        const gameAfter =
            await web3.eth.getBalance(gameAddress);
        const ownerAfter =
            await web3.eth.getBalance(owner);

        console.log("SWAP CORRECTO");
        console.log("Saldo Game despues:",
            gameAfter.toString());
        console.log("ETH recibidos por owner (wei):",
            (BigInt(ownerAfter.toString()) -
             BigInt(ownerBefore.toString())).toString()
        );
        console.log("Logs:", result.logs);

    } catch (error) {
        console.log("ERROR:", error.message);
    }
})();