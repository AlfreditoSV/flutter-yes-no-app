
import 'package:dio/dio.dart';
import 'package:yes_no_app/domain/entities/yes_no.dart';
import 'package:yes_no_app/infraestructure/mappers/yes_no_map.dart';
import 'package:yes_no_app/infraestructure/models/yes_no_model.dart';
class GetYesNoAnsware {

  final Dio _dio=Dio();


  Future<YesNo> getYesNoAnsware()async{
    try{
      final response=await _dio.get('https://yesno.wtf/api');
      

      final entity= YesNoMap.yesNoToEntity(YesNoModel.fromJsonMap(response.data));

      return entity;
    }catch(error){
      throw Exception('Error al obtener respuesta');
    }

  }

}
