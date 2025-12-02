import 'package:flutter/material.dart';

class Sms extends StatelessWidget {
  const Sms({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SMS gateway service',),
      backgroundColor: Colors.indigo[900], foregroundColor: Colors.white,),
      body: ListView(

        children: [
        Image.network('https://ttct.net/assets/tamimah-images-extra/about-img.png'),
        Center(
          child: Text('SPREADING WINGS OF TECHNOLOGY', style: TextStyle(
              fontSize: 16.0, color: Colors.indigoAccent, fontWeight: FontWeight.bold),),
        ),
        Center(
          child: Text('Tamimah SMS Gateway', style: TextStyle(
              fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
        ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('Tamimah an SMS Marketing Company in Oman has a Wide Range of SMS Gateway Solutions. They range from “Enterprise Solutions” for the Government and Corporate sectors to “Lite Solutions” for smaller industries. Our solutions include a Modem Based SMS solution which has “Push & Pull” features, an Online SMS portal for Bulk SMS users, as well as bulk SMS and local SMS gateway service provider. All of our solutions can be seamlessly integrated with the existing systems of any organization..',
                textAlign: TextAlign.justify, style: TextStyle(
                  fontSize: 15.0, color: Colors.black,),),
            ),
          ),
          SizedBox(height: 40.0,),

          Image.network('https://ttct.net/assets/tamimah-images-extra/plan_image.png'),
          SizedBox(height: 15.0,),
          Center(
            child: Text('SMS Gateway Server', style: TextStyle(
                fontSize: 30.0, color: Colors.black, fontWeight: FontWeight.bold),),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text('Portal build in latest .net framework with lots of enhanced customer experience for sending SMS like Contacts, groups, file2SMS, Personalised SMS, etc. Portal also support https model and it can be integrated with active directory for fetching the existing contacts and distribution list with searching facility. Portal also have features like hierarchy of organization with departments, SMS Quota allocating etc. Portal has multilayer user architecture including public and private contact, template management. Also included below features in the 3.5 version.'
            ,textAlign: TextAlign.justify,),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('✔ Contact Centre Application'),
                Text('✔ Task / meeting Scheduler module'),
                Text('✔ Auto Push Service Configuration Module'),
                Text('✔ New Statistical Reports'),
                Text('✔ Message processing wise report'),
                Text('✔ Graphical Reports with Custom design'),
                Text('✔ Dashboard (Including custom reports / graph)'),
              ],
            ),
          )

      ],)
    );
  }
}
