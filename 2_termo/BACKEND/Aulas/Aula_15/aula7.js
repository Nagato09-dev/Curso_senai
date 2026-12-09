const input = require("prompt-sync")({sigint: true})
const fs = require("node:fs");
const arquivo = __dirname + "/produtos.json"

function buscarIndice(produtos, id) {
    for(let i=0; i<produtos.length;i++) {
        if (produtos[i].id === id) {
            return i;
        }
    }
    return -1;
}

function cadastrarProduto(id, nome, quantidade) {
     if (!Number.isInteger(id) || id <= 0) { 
        console.log("O ID deve ser um numero inteiro positivo.");
        return 
    } 

    const produto = {
        id: id,
        nome: nome,
        quantidade: quantidade
    };

    if (buscarIndice(produtos, id) !== -1 ) {
    console.log("ID ja cadastrada");
        return;
    }

    produtos.push(produto);
    const textoAtualizado = JSON.stringify(produtos, null, 2);
    fs.writeFileSync(arquivo, textoAtualizado);
    console.log("Produto salvo no arquivo.");
}

if (!fs.existsSync(arquivo)) {
    fs.writeFileSync(arquivo, "[]");
}

const texto = fs.readFileSync(arquivo, "utf8");
const produtos = JSON.parse(texto)



const id = Number(input("ID do produto: "))
const nome = input("Nome do produto: ")
const quantidade = Number(input("Quantidade do produto: "))
cadastrarProduto(id, nome, quantidade);
