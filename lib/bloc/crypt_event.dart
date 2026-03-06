part of 'crypt_bloc.dart';

sealed class CryptEvent extends Equatable {
  const CryptEvent();

  @override
  List<Object> get props => [];
}

final class GetAllCryptEvent extends CryptEvent{}
final class GetDeteilCryptEvent extends CryptEvent{
  const GetDeteilCryptEvent({required this.nameCoin});
  final String nameCoin;

  @override
  List<Object> get props => [nameCoin];
}
