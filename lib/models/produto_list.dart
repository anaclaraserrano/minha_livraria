import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:minha_livraria/database/dummyProduct.dart';
import 'package:minha_livraria/models/product.dart';
import 'dart:math';

//Classe responsável por gerenciar os produtos
class ProdutoList with ChangeNotifier{

  final List<Product> _itens = dummyProducts;

  List<Product> get itens => [..._itens];
  List<Product> get favoriteItens => _itens.where((prod) => prod.isFavorite).toList(); 
  
  int get itensCont{return _itens.length;}
  
  void saveProduct(Map<String,Object> data){
    bool hasId= data['id'] != null;

    final product = Product(
      id: hasId ? data['id'] as String: Random().nextDouble().toString(),
      nome: data['nome'] as String,
      description: data['description'] as String,
      price: data['price'] as double,
      imageUrl: data['imageUrl'] as String,
    );

    if(hasId){updateProduct(product);
    }
    else {
    addProduct(product);
    }}

    //adicionar
    void addProduct(Product product){
      _itens.add(product);
      notifyListeners();
    }

    //atalizar
    void updateProduct(Product product){
      int index = _itens.indexWhere((p) => p.id == product.id);
      if (index >=0 ){
        _itens[index] = product;
        notifyListeners();
      }
    }

    //remover
    void removeProduct(Product product){
      int index = _itens.indexWhere((p) => p.id == product.id);
      if (index >=0 ){
        _itens.removeWhere((p) => p.id == product.id);
        notifyListeners();
      }
    }
}