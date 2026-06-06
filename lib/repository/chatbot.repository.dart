import 'dart:convert';
import 'package:dwm_bot/model/chabot.model.dart';
import 'package:http/http.dart' as http;
class ChatBotRepository{
  Future<Message> askLargeLanguageModel(String question) async{
    // Before:
//final String token = "ghp_xxxxxxxxxxxxxxx"; 

// After:
// final String token = String.fromEnvironment('GITHUB_TOKEN');
                        

                        final headers = {
                          "Content-Type": "application/json",
                          "Authorization": "",
                        };

                        var body = {
                          "model": "",
                          "messages": [
                            {"role": "user", "content": question},
                          ],
                          "stream": false,
                        };

                        try{
                          http.Response response = await http
                            .post(
                              Uri.parse(url),
                              headers: headers,
                              body: json.encode(body),
                            );


                            if(response.statusCode == 200){
                              Map<String,dynamic> result = jsonDecode(response.body);
                              Message message = Message(messages: result['choices'][0]['message']['content'],type: "assistant");
                              return message;
                            }else{
                              return throw("Error${response.statusCode}");
                            }
                        }catch(err){
                          return throw("Error ${err.toString()}");
                        }


                        
}
}