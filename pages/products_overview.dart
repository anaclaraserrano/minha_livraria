//Criando as opções com filtro (enum)

import 'package:flutter/material.dart';
import 'package:minha_livraria/models/product.dart';
import 'package:minha_livraria/utilis/app_routes.dart';
import 'package:provider/provider.dart';

enum filterOptions{
  favorite,
  all,
}

class ProductsOverview extends StatefulWidget{
  const ProductsOverview ({Key? Key}) : super (key: key);

  @override
  State<ProductsOverview> createState() => _ProductsOverviewState();
}

class _ProductsOverviewState extends State<ProductsOverview>{
  bool _showFavoriteOnly = false;

  @override
  Widget build(BuildContext BuildContext){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Livraria'),
        actions: [
          //o menuzinho de cima: tres pontinhos
          PopupMenuButton(icon: const Icon(Icons.more_vert),
          itemBuilder: (_) => [
            const PopupMenuItem( value: filterOptions.favorite,child: Text('Seus Favoritos'),),
             const PopupMenuItem( value: filterOptions.all,child: Text('Todos'),),
          ],
        
          onSelected: (filterOptions selectedValue){
            setState(() {
              if (selectedValue == filterOptions.favorite) {
                _showFavoriteOnly = true;
              }
              else{ _showFavoriteOnly = false;}
            });
          },
          ),

        
          Consumer<Cart>child: IconButton(onPressed: (){
            Navigator.of(context).pushNamed(AppRoutes.cart);
          },

          icon: const Icon(Icons.shopping_cart),
          ),
          builder: (context,cart,child) => Badge(
            value: cart.itensCount.toString(),
            child: child!,
          ),
        ],
          ),
          body: ProductGrid(_showFavoriteOnly),
          drawer: const AppDrawer(),
          
      );
    }
}