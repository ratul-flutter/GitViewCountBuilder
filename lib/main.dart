
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp ({super.key});

Widget build(BuildContext context) {
  return MaterialApp(
     debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage ({super.key});

Widget build(BuildContext context) {
  TextEditingController PhoneControlar = TextEditingController();
  TextEditingController passwordControlar = TextEditingController();

    return Scaffold(
       appBar: AppBar(
         leading: IconButton(
             onPressed: () {
               ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text("Delete Icon Click")),
               );
             },
             icon: Icon(Icons.delete, color: Colors.red),
         ),

         title: Text("Bkash Page", style: TextStyle(
             fontSize: 20,
             letterSpacing: 2,
             color: Colors.pink,
           ),
         ),

         backgroundColor: Colors.amber,
         foregroundColor: Colors.green,
         centerTitle:true,

         actions: [
           IconButton(
               onPressed: () {
                 ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Share Icon Click")),
                 );
               },
               icon: Icon(Icons.share, color: Colors.green),
           ),

          IconButton(
              onPressed: () {
               ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text("Notificoant Icon Click")),
               );
             },
              icon: Icon(Icons.notification_add),
            ),
         ],

         bottom: PreferredSize(
           preferredSize: Size.fromHeight(40),
               child: Padding(
               padding: EdgeInsets.all(10),

               child: Container(
                 height: 40,
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(10),
                 ),

                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search Product",
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: Icon(Icons.check_circle),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                  onChanged: (value) {
                    print(value);
                  },
                ),
               ),
             ),
         ),
       ),

       body: SingleChildScrollView(
         padding: EdgeInsets.all(8),
         child: Column(
           children: [

             GridView.count(
               crossAxisCount: 4,
               crossAxisSpacing: 10,
               mainAxisSpacing: 10,

               shrinkWrap: true,
               physics: const NeverScrollableScrollPhysics(),

               children: [
                 Container(
                   color: Colors.red,
                 ),
                 Container(
                   color: Colors.green,
                 ),
                 Container(
                   color: Colors.orange,
                 ),
                 Container(
                   color: Colors.teal,
                 ),
                 Container(
                   color: Colors.teal,
                 ),
                 Container(
                   color: Colors.red,
                 ),
                 Container(
                   color: Colors.green,
                 ),
               ],
             ),
             SizedBox(height: 30,),



             GridView.builder(
               shrinkWrap: true,
               physics: NeverScrollableScrollPhysics(),
               itemCount: 8,

               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 4,
                 crossAxisSpacing: 12,
                 mainAxisSpacing: 12
               ),

               itemBuilder: (context, index) {
                 return Column(
                   children: [
                     // গোল বাটন
                     Container(
                       height: 65,
                       width: 65,

                       decoration: BoxDecoration(
                         color: Colors.pink,
                         shape: BoxShape.circle,

                       boxShadow: [ BoxShadow(
                             color: Colors.grey.shade300,
                           ),
                         ]
                       ),

                       child: Icon( Icons.phone,
                         color: Colors.white,
                         size: 30,
                       ),
                     ),
                     SizedBox(height: 8),

                     Text("Mobile", style: TextStyle(
                         fontSize: 14,
                         fontWeight: FontWeight.bold,
                       ),
                     ),

                     Text("Recharge", style: TextStyle(
                         fontSize: 12,
                         color: Colors.grey,
                       ),
                     ),
                   ],
                 );
               },
             ),



             GridView.builder(
               shrinkWrap: true,
               physics: NeverScrollableScrollPhysics(),
               itemCount: 8,

               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                 crossAxisCount: 4,
                 crossAxisSpacing: 12,
                 mainAxisSpacing: 12,
               ),

               itemBuilder: (context, index) {
                 return Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [

                     // গোল বাটন
                     Container(
                       height: 65,
                       width: 65,

                       decoration: BoxDecoration(
                         shape: BoxShape.circle,

                         gradient: LinearGradient(
                           colors: [Colors.pink, Colors.deepPurple],
                           begin: Alignment.topLeft,
                           end: Alignment.bottomRight,
                         ),

                         boxShadow: [ BoxShadow(
                             color: Colors.pink.withValues(alpha: 0.3),
                             blurRadius: 10,
                             offset: Offset(0, 5),
                           ),
                         ],
                       ),

                       child: Icon( Icons.send_sharp,
                         color: Colors.white,
                         size: 30,
                       ),
                     ),

                     SizedBox(height: 8),

                     Text("Send", textAlign: TextAlign.center,
                       style: TextStyle(
                         fontSize: 14,
                         fontWeight: FontWeight.bold,
                       ),
                     ),

                     Text("Recharge", textAlign: TextAlign.center,
                       style: TextStyle(
                         fontSize: 12,
                         color: Colors.grey,
                       ),
                     ),
                   ],
                 );
               },
             ),





           ],
         ),
       ),

    );
  }
}