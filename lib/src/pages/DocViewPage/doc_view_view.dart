import 'dart:async';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:trapp/config/app_config.dart' as config;
import 'package:trapp/src/elements/keicy_raised_button.dart';
import 'package:url_launcher/url_launcher.dart';

class DocViewView extends StatefulWidget {
  final String? doc;
  final String? appBarTitle;

  DocViewView({Key? key, this.doc, this.appBarTitle}) : super(key: key);

  @override
  _DocViewViewState createState() => _DocViewViewState();
}

class _DocViewViewState extends State<DocViewView> {
  /// Responsive design variables
  double deviceWidth = 0;
  double deviceHeight = 0;
  double statusbarHeight = 0;
  double bottomBarHeight = 0;
  double appbarHeight = 0;
  double widthDp = 0;
  double heightDp = 0;
  double fontSp = 0;
  ///////////////////////////////

  @override
  void initState() {
    super.initState();

    /// Responsive design variables
    deviceWidth = 1.sw;
    deviceHeight = 1.sh;
    statusbarHeight = ScreenUtil().statusBarHeight;
    bottomBarHeight = ScreenUtil().bottomBarHeight;
    appbarHeight = AppBar().preferredSize.height;
    widthDp = ScreenUtil().setWidth(1);
    heightDp = ScreenUtil().setWidth(1);
    fontSp = ScreenUtil().setSp(1) / ScreenUtil().textScaleFactor;
    ///////////////////////////////
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF162779),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          widget.appBarTitle!,
          style: TextStyle(fontSize: fontSp * 18, color: Colors.white),
        ),
        elevation: 0,
      ),
      body: Center(
        child: KeicyRaisedButton(
          width: widthDp * 160,
          height: heightDp * 40,
          color: config.Colors().mainColor(1),
          borderRadius: heightDp * 6,
          child: Text(
            "Open Document",
            style: TextStyle(fontSize: fontSp * 14, color: Colors.white),
          ),
          onPressed: () async {
            final docUrl = widget.doc;
            if (docUrl == null || docUrl.isEmpty) return;
            final uri = Uri.tryParse(docUrl);
            if (uri == null) return;
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          },
        ),
      ),
    );
  }

  Future<File?> createFileOfPdfUrl() async {
    Completer<File> completer = Completer();
    try {
      String url = widget.doc!;
      final filename = url.substring(url.lastIndexOf("/") + 1);
      var request = await HttpClient().getUrl(Uri.parse(url));
      var response = await request.close();
      var bytes = await consolidateHttpClientResponseBytes(response);
      var dir = await getApplicationDocumentsDirectory();
      File file = File("${dir.path}/$filename");
      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
      return completer.future;
    } catch (e) {
      return null;
    }
  }
}
