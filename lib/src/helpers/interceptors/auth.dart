import 'dart:convert';

import 'package:http_interceptor/http_interceptor.dart';
import 'package:trapp/src/helpers/http_plus.dart';
import 'package:trapp/src/providers/BridgeProvider/bridge_provider.dart';
import 'package:trapp/src/providers/BridgeProvider/bridge_state.dart';
import 'package:trapp/environment.dart';

class AuthInterceptor implements InterceptorContract {
  //Note:: URLs for which should not send token in any case.
  List<String> blacklist = [
    "user/login",
    "user/register",

    "user/forgot",
    "user/forgot_verify",

    "user/initiateEmailVerification",
    "user/confirmEmailVerification",
    "user/initiateMobileVerification",
    "user/confirmEmailVerification",

    //Deprecated
    "user/resend_verify_link",
    "user/verify_otp",
  ];

  @override
  bool shouldInterceptRequest() => true;

  @override
  bool shouldInterceptResponse() => true;

  @override
  Future<BaseRequest> interceptRequest({required BaseRequest request}) async {
    String currentRoute = request.url.toString().replaceAll(Environment.apiBaseUrl!, "");
    if (!blacklist.contains(currentRoute)) {
      String authToken = await getAuthToken();
      if (authToken != "") {
        request.headers["Authorization"] = "Bearer " + authToken;
      }
    }

    return request;
  }

  @override
  Future<BaseResponse> interceptResponse({required BaseResponse response}) async {
    if (response.statusCode == 401 || response.statusCode == 408) {
      if (response is Response && response.body.isNotEmpty) {
        var responseData = json.decode(response.body);
        if (responseData['message'] == "jwt expired" || responseData['message'] == "Invalid jwtToken") {
        BridgeProvider().update(
          BridgeState(
            event: "log_out",
            data: {
              "message": "Invalid token",
            },
          ),
        );
        }
      }
    }
    return response;
  }
}
