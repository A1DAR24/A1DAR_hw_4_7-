part of 'crypt_bloc.dart';

sealed class CryptState extends Equatable {
  const CryptState();

  @override
  List<Object> get props => [];
}

final class CryptInitial extends CryptState {}

final class LoadingCryptState extends CryptState {}

final class LoadedCryptState extends CryptState {
  const LoadedCryptState({required this.listCryptModel});
  final ListCryptModel listCryptModel;

  @override
  List<Object> get props => [listCryptModel];
}

final class LoadedDeteilCryptState extends CryptState {
  const LoadedDeteilCryptState({required this.cryptModel});
  final ListCryptModel cryptModel;

  @override
  List<Object> get props => [cryptModel];
}

final class ErrorCryptState extends CryptState {}
