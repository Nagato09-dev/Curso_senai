const item = { id: 1, nome: "Mouse", quantidade: 4};
console.log(item.nome);
const materiais = [ item,
    {id:2, nome: "Teclado", quantidade:2}
];
console.log("---")
console.log(materiais[0].quantidade);
materiais[1].quantidade = 5;

let total = 0;

for (let i=0; i < materiais.length; i++) {
    console.log(materiais[i].id, materiais[i].nome, materiais[i].quantidade);
    total +=  total + materiais[i].quantidade;
    total +=  total
}
console.log(`Total: ${total}`);