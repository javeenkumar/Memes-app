import 'package:flutter/foundation.dart';
import 'package:memes/Model/MemeModel.dart';
import 'package:memes/services/MemeAPi.dart';

class MemeProvider with ChangeNotifier{

  MemeProvider(){
    setApi();
  }

  MemeModel? _getapi;
  bool _isloading = false;

  get getapi => _getapi;
  bool get isloading => _isloading;

  void setLoading(value){
    _isloading = value;
    notifyListeners();
  }

  void setApi()async{
    setLoading(true);
    _getapi = await MemeApi.fetchMeme();
    setLoading(false);
  }
}
