import 'package:flutter/material.dart';

class MobileApps extends StatelessWidget {
  const MobileApps({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Call Center Solutions',),
          backgroundColor: Colors.indigo[900],
          foregroundColor: Colors.white,
        ),
        body: ListView(

          children: [
            Image.network('https://ttct.net/assets/img/tamimah-common-images/tamimah-mobile-app.png'),
            Center(
              child: Text('SPREADING WINGS OF TECHNOLOGY', style: TextStyle(
                  fontSize: 16.0, color: Colors.indigoAccent, fontWeight: FontWeight.bold),),
            ),
            Center(
              child: Text('Mobile Apps', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text('At Tamimah, we convert your business ideas into viable mobile applications. Our excellent and highly creative team of developers combined with our years of experience in the field gives us the edge in making mobile applications which are perfectly suited to your business needs. Be it IOS App development, Android or Windows platform we have highly trained and expert developers who would solve your business predicaments using just a simple mobile phone application. Our apps have secured Regional as well as National awards in various categories thus keeping us among the best mobile app companies in Muscat Oman. We deliver native apps which work on iOS using the iPhone app builder, Android or Windows platforms, and even hybrid mobile applications as per your requirement..',
                  textAlign: TextAlign.justify, style: TextStyle(
                    fontSize: 15.0, color: Colors.black,),),
              ),
            ),
            SizedBox(height: 40.0,),

            Image.network('https://ttct.net/assets/img/tamimah-portfolio/Baladiyeti.png'),
            SizedBox(height: 15.0,),
            Center(
              child: Text('Baladiyeti', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('➡ Contact center'),
                  Text('➡ Rent Contract'),
                  Text('➡ Municipal Licence'),
                  Text('➡ Parking'),

                ],
              ),
            ),
            SizedBox(height: 40.0,),

            Image.network('https://ttct.net/assets/img/tamimah-portfolio/ONEIC.png'),
            SizedBox(height: 15.0,),
            Center(
              child: Text('ONEIC', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('➡ Electricity and Water bill payment'),
                  Text('➡ Prepaid Recharge'),
                  Text('➡ Account creation and management'),
                  Text('➡ Location Services'),

                ],
              ),
            ),
            SizedBox(height: 40.0,),

            Image.network('https://ttct.net/assets/img/tamimah-portfolio/OIFC.png'),
            SizedBox(height: 15.0,),
            Center(
              child: Text('OIFC', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('➡ Electricity and Water bill payment'),
                  Text('➡ Prepaid Recharge'),
                  Text('➡ Account creation and management'),
                  Text('➡ Location Services'),

                ],
              ),
            ),
            SizedBox(height: 40.0,),

            Image.network('https://ttct.net/assets/img/tamimah-portfolio/Toyota-Oman.png'),
            SizedBox(height: 15.0,),
            Center(
              child: Text('Toyota Oman', style: TextStyle(
                  fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('➡ Appointment Request management'),
                  Text('➡ My Garage Owner Services'),
                  Text('➡ Loyalty Program'),
                  Text('➡ Car Care Services'),
                ],
              ),
            ),

          ],)
    );
  }
}
