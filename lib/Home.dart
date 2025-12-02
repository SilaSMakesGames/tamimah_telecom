import 'package:flutter/material.dart';
import 'package:animated_gradient/animated_gradient.dart';
import 'package:url_launcher/url_launcher.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int _selectedIndex = 0;
  final TextEditingController _controller = TextEditingController();


  @override @override
  void initState() {
    super.initState();
    // TODO: implement initState
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      switch (index){
        case 0:
          print('home');
          break;
        case 1:
          final Uri phoneUri = Uri(scheme: 'tel', path: '+96812345678');
          openLink(phoneUri);
          break;
        case 2:
          Navigator.pushNamed(context, '/chat');
          break;
      }
    });
  }

  Future<void> openLink( Uri _url) async {
    if (!await launchUrl(_url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $_url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.network('https://ttct.net/assets/img/logo.png', scale: 1.4,),
        backgroundColor: Colors.indigo[900],

      ),
      backgroundColor: Colors.white,
      body: AnimatedGradient(
        colors: [
          ?Colors.indigo[500],
          ?Colors.indigo[300],
          ?Colors.indigo[200],
        ],
        child: SafeArea(child: Container(

          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 100.0,
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding:  EdgeInsets.all(10.0),
                        child: Image.asset('assets/coding.png'),
                      ),
                      Padding(
                        padding:  EdgeInsets.all(10.0),
                        child: Image.asset('assets/text-message.png'),
                      ),
                      Padding(
                        padding:  EdgeInsets.all(10.0),
                        child: Image.asset('assets/app.png'),
                      ),
                      Padding(
                        padding:  EdgeInsets.all(10.0),
                        child: Image.asset('assets/ai.png'),
                      ),
                    ],
                  ),
                ),
                ),
                Container(
                  padding: EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 30.0),
                  color: Colors.indigo[500],
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5.0),
                        child: Text('How can we help you?',style: TextStyle(
                          fontSize: 25.0,color: Colors.white,
                        ),),
                      ),
                      TextField(
                        controller: _controller,
                        enabled: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hint: Text('Ask anything from our Ai support...',
                            textAlign: TextAlign.center,style:
                            TextStyle( color: Colors.grey[600],
                            fontSize: 20.0),),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24.0),
                            borderSide: BorderSide.none,

                          )
                        ),
                        onSubmitted: (String value) => Navigator.pushNamed(context, '/chat',arguments: value,),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.0,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){
                    Navigator.pushNamed(context, '/sms');
                  }, label: Text('SMS Gateway'),
                  icon: Icon(Icons.sms),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){
                    Navigator.pushNamed(context, '/MobileApps');
                  }, label: Text('Mobile apps'),
                    icon: Icon(Icons.mobile_friendly),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){
                    Navigator.pushNamed(context, '/CallCenter');
                  }, label: Text('Call center solutions'),
                    icon: Icon(Icons.call),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){}, label: Text('Could based solutions'),
                    icon: Icon(Icons.cloud),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){}, label: Text('Chat bots'),
                    icon: Icon(Icons.chat),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){}, label: Text('Digi-hawk marketing'),
                    icon: Icon(Icons.location_on),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ElevatedButton.icon(onPressed: (){}, label: Text('Marketeazy',),
                    icon: Icon(Icons.shop),style: ButtonStyle(
                      alignment: Alignment.centerLeft,),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Text('Our Mobile Apps', textAlign: TextAlign.center,),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: ClipRRect(
                    borderRadius: BorderRadius.circular(25.0),
                    child: InkWell(onTap: (){openLink(Uri.parse('https://play.google.com/store/apps/details?id=mm.gov.baladiyeti'));},
                        child:
                        Image.network('https://ttct.net/assets/img/Tamimah-App-Icons/Baladiyeti.png',
                        width: 85,
                        height: 85,),
                        ),
                    ),
                  ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(25.0),
                                          child: InkWell(onTap: (){openLink(Uri.parse('https://play.google.com/store/apps/details?id=com.oifcoman'));},
                          child:
                          Image.network('http://ttct.net/assets/img/Tamimah-App-Icons/OIFC.png',
                            width: 85,
                            height: 85,),
                        ),
                                      ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(25.0),
                                          child: InkWell(onTap: (){openLink(Uri.parse('https://www.heac.gov.om/index.php/en/mobile-application'));},
                          child:
                          Image.network('http://ttct.net/assets/img/Tamimah-App-Icons/heac.png',
                            width: 85,
                            height: 85,),
                        ),
                                      ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(25.0),
                          child: InkWell(onTap: (){openLink(Uri.parse('https://play.google.com/store/apps/details?id=com.oomcoapp'));},
                          child:
                          Image.network('http://ttct.net/assets/img/Tamimah-App-Icons/OOMCO-with-Border.jpg',
                            width: 85,
                            height: 85,),
                        ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
            ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.indigo[700],
        unselectedItemColor: Colors.grey[700],
      items:  [
        BottomNavigationBarItem(icon: Icon(Icons.home),
          label: 'Home',backgroundColor: Colors.grey[200]),
        BottomNavigationBarItem(icon: Icon(Icons.call),
            label: 'Call Us',backgroundColor: Colors.grey[200],),
        BottomNavigationBarItem(icon: Icon(Icons.chat),
          label: 'Chat',backgroundColor: Colors.grey[200]),


      ],

    ),
    );
  }
}
