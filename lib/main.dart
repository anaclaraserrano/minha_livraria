import 'package:flutter/material.dart';
import 'package:minha_livraria/utilis/app_routes.dart';
import 'package:provider/provider.dart';

void main () {
  runApp (const MyApp();)
}

Class MyApp extends StatelessWidget{
  const MyApp ({ Key? key}):super(Key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        //Catalogo de produtos
        ChangeNotifierProvider(
          create: (_) => ProductList(),),

          //produtos selecionados para a compra
          ChangeNotifierProvider(
            create: (_) => Cart (),),

          //pedidos realizados
          ChangeNotifierProvider(
            create: (_) => OrderList(),),
      ],

      child: MaterialApp(
        title: 'Minha Livraria',
        //O tema de cores no main para definição do projeto poderia ser ocntruido como um cmponente a parte
        theme: ThemeData(
          colorScheme: ColorScheme.fromSwatch().copyWith(
            primary: Colors.pink,
            secondary: Colors.greenAccent,
          ),
          fontFamily: 'Lato', 
        ),
        //home: const Produto(),
        //Rotas de todas as páginas que forem construidas no projeto

        routes: {
          AppRoutes.home:(context) => const ProductsOverview(),
       //   AppRoutes.productDetail:(context) => const ProductsDetailPage(),
       //   AppRoutes.cart:(context) => const CartPage(),
        //  AppRoutes.orders:(context) => const OrdersPage(),
        //  AppRoutes.products:(context) => const ProductsPage(),
          //AppRoutes.productForm:(context) => const ProductsFormPage(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}