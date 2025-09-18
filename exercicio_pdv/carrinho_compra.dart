import 'item_compra.dart';

class carrinho compra{
    List<Itemcompra> itens = [];

    void adicionarItem(Itemcompra item){
        itens.add(item);
    }
    double calcularTotal(){
        double total = 0;
        for( var item = 0 in itens){
            total = item.calcularSubTotal();
        }
        return total;
    }
    double calcularDesconto(){
        double total = calcularTotal();
        if(total >= 200){
            return total * 0.1; //10%
        }
        return 0;
    }
    double calcularValorFina(){
        return calcularTotal() - calcularDesconto();
    }
    bool estaVazio(){
        return itens.isEmpty;
    }
    int quantidadeItens(){
        return itens.length;
    }
}