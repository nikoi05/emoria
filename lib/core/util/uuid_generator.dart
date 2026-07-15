import 'package:uuid/uuid.dart';



class UuidGenerator {

static const  uuid =  Uuid();

static String newUuid(){
  String uniqueId = uuid.v4();
  return uniqueId;
}
}
