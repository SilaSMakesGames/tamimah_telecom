import 'package:flutter/material.dart';

class CallCenter extends StatelessWidget {
  const CallCenter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Call Center Solutions',),
          backgroundColor: Colors.indigo[900],
          foregroundColor: Colors.white,
        ),
        body: ListView(

          children: [
            Image.network('https://ttct.net/assets/img/tamimah-common-images/Tamimah-call-center.png'),
            Center(
              child: Text('SPREADING WINGS OF TECHNOLOGY', style: TextStyle(
                  fontSize: 16.0, color: Colors.indigoAccent, fontWeight: FontWeight.bold),),
            ),
            Center(
              child: Text('Call Center Solutions', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text('Tamimah Telecom has unrivalled expertise in developing and delivering computer-based telephony solutions. We provide call center services in Oman which can be implemented across enterprises for effective customer service. The company has pioneered a wide range of voice applications that cover the varied spectrum of the telecom industry. Services are custom designed as per requirements and the call center services for small businesses as well as for large enterprises are tuned accordingly. Our outbound call center services are designed to minimize cost with maximising the range with targeted audience.',
                  textAlign: TextAlign.justify, style: TextStyle(
                    fontSize: 15.0, color: Colors.black,),),
              ),
            ),
            SizedBox(height: 40.0,),

            Image.network('https://ttct.net/assets/img/tamimah-common-images/Tamimah-call-center-1.png'),
            SizedBox(height: 15.0,),
            Center(
              child: Text('Benefits', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('✔ Helps you to achieve service-level objectives'),
                  Text('✔ Workforce management solutions'),
                  Text('✔ Multiple calls handling through different channels'),
                  Text('✔ Reliable & scalable call center system'),
                  Text('✔ Supports small & large contact centers'),
                  Text('✔ Automate inbound/outbound call handling'),
                  Text('✔ 24×7 customer support & agent transfe'),
                ],
              ),
            )

          ],)
    );
  }
}
