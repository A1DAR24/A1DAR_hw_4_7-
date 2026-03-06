import 'package:dio/dio.dart';
import 'package:lesson_4_7/models/list_crypt_model.dart';

class Cryptapi {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: "https://min-api.cryptocompare.com/"),
  );

  final String _defaultCoins =
      "BTC,ETH,BNB,SOL,AID,CAG,DOV,LTC,BOND,BETA,WING,TWT,DOGE,FORTH,TRX,MLN,LINK,BICO,CAKE,LQTY,POND";

  Future<ListCryptModel> getListCrypt() async {
    try {
      final Response response = await _dio.get(
        "data/pricemultifull",
        queryParameters: {"fsyms": _defaultCoins, "tsyms": "USD"},
      );
      return ListCryptModel.fromJson(response.data);
    } catch (e) {
      throw Exception("Ошибка при загрузке данных: $e");
    }
  }

  Future<ListCryptModel> getCrypt({required String nameCoin}) async {
    try {
      final Response response = await _dio.get(
        "data/pricemultifull",
        queryParameters: {
          "fsyms": nameCoin,
          "tsyms": "USD",
        },
      );
      return ListCryptModel.fromJson(response.data);
    } catch (e) {
      throw Exception("Ошибка при поиске монеты $nameCoin: $e");
    }
  }
}
