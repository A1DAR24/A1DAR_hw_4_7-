import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_4_7/api/cryptApi.dart';
import 'package:lesson_4_7/bloc/crypt_bloc.dart';
import 'package:lesson_4_7/ui/deteil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CryptBloc _cryptBloc = CryptBloc(Cryptapi());

  @override
  void initState(){
    super.initState();
    _cryptBloc.add(GetAllCryptEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CryptBloc, CryptState>(
          bloc: _cryptBloc,
          builder: (context, state) {
            if (state is LoadedCryptState) {
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: state.listCryptModel.crypts.length,
                itemBuilder: (context, index) {
                  final crypt = state.listCryptModel.crypts[index];

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DeteilPage(
                            image: crypt.image, 
                            nameCoin: crypt.nameCoin, 
                            price: crypt.price, 
                            currency: crypt.currency
                            )
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Expanded(child: Text(crypt.nameCoin)),
                      ],
                    ),
                  );
                },
              );
            }
            if (state is ErrorCryptState) {
              return Center(child: Text('ERROR'));
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}