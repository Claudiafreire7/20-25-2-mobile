import 'produto.dart';

class Itemcompra{
    Produto produto;
    int quantidade;

    Itemcompra(this.produto, this.quantidade);

    double calcularSubTotal(){
        return quantidade * produto.valorUnitario;
    }
@override
    String toString(){
        return ''' ${produto.nome} - ${quantidade} unid X
        R\$ ${produto.valorUnitario.toStringAsFixed(2)}=
        R\$ ${calcularSubTotal().toStringAsFixed(2)} 
        ''';
    
}