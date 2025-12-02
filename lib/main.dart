import 'package:flutter/material.dart';
import 'package:tamimah_telecom/Home.dart';
import 'package:tamimah_telecom/chatbot/chat.dart';
import 'package:tamimah_telecom/loading.dart';
import 'package:tamimah_telecom/pages/call_center.dart';
import 'package:tamimah_telecom/pages/mobile-apps.dart';
import 'package:tamimah_telecom/pages/sms_info.dart';

void main() => runApp(MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) =>Loading(),
    '/Home': (context) => Home(),
    '/sms': (context) => Sms(),
    '/CallCenter': (context) => CallCenter(),
    '/MobileApps': (context) => MobileApps(),
    '/chat': (context) => Chat(),
  },
));




