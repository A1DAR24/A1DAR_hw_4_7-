import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lesson_4_7/api/cryptApi.dart';
import 'package:lesson_4_7/models/list_crypt_model.dart';

part 'crypt_event.dart';
part 'crypt_state.dart';

class CryptBloc extends Bloc<CryptEvent, CryptState> {
  CryptBloc(this._api) : super(CryptInitial()) {
    on<GetAllCryptEvent>((_getAllCrypt));
    on<GetDeteilCryptEvent>((_getDeteilCrypt));
  }

  final Cryptapi _api;

  Future<void> _getAllCrypt(
    GetAllCryptEvent event,
    Emitter<CryptState> emit,
  )async{
    emit(LoadingCryptState());
    try{
      final ListCryptModel listCryptModel = await _api.getListCrypt();
      emit(LoadedCryptState(listCryptModel: listCryptModel));
    }
    catch(e, stackTrace){
      print(stackTrace);
      print(e);
    }
  }

  Future<void> _getDeteilCrypt(
    GetDeteilCryptEvent event,
    Emitter<CryptState> emit,
  )async{
    emit(LoadingCryptState());
    try{
      final ListCryptModel listCryptModel = await _api.getCrypt(nameCoin: event.nameCoin);
      emit(LoadedDeteilCryptState(cryptModel: listCryptModel));
    }
    catch(e, stackTrace){
      print(stackTrace);
      print(e);
    }
  }
}
