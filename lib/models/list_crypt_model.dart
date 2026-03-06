import 'package:equatable/equatable.dart';

class ListCryptModel extends Equatable{
  const ListCryptModel({required this.crypts});
  
  final List<CryptModel> crypts;

 factory ListCryptModel.fromJson(Map<String, dynamic> json) {
  List<CryptModel> cryptsList = [];
  
  
  final rawData = json["RAW"] as Map<String, dynamic>;

  
  rawData.forEach((coinName, value) {
    final coinData = value as Map<String, dynamic>;
    final details = coinData.values.first; 
    
    cryptsList.add(CryptModel.fromJson(details));
  });

  return ListCryptModel(crypts: cryptsList);
}


  @override
  List<Object?> get props => [crypts];

}

class CryptModel extends Equatable {
  const CryptModel({
    required this.image,
    required this.nameCoin,
    required this.price,
    required this.currency,
  });

  final String image;
  final String nameCoin;
  final double price; 
  final String currency;

  factory CryptModel.fromJson(Map<String, dynamic> json) {
    return CryptModel(
      image: "https://www.cryptocompare.com${json["IMAGEURL"]}",
      nameCoin: json["FROMSYMBOL"] ?? "",
      price: (json["PRICE"] as num).toDouble(), 
      currency: json["TOSYMBOL"] ?? "",
    );
  }

  @override
  List<Object?> get props => [image, nameCoin, price, currency];
}