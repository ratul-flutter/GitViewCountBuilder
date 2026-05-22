
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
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
       TextEditingController PasswordControlar = TextEditingController();
       final formKey = GlobalKey<FormState>();

  return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Delete Icon Click")),
              );
            },
            icon: Icon(Icons.delete),
         ),

        title: Text("HomePage"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        centerTitle:true,

        actions: [
          IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Delete Icon Click")),
                );
              },
              icon: Icon(Icons.share),
          ),

          IconButton(
              onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Notificant Icon Click")),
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
                 borderRadius: BorderRadius.circular(12),
               ),
            child: TextField(
                 decoration: InputDecoration(
                   hintText: "Search Product",
                   prefixIcon: Icon(Icons.search),
                   suffixIcon: Icon(Icons.check_circle),
                   border: InputBorder.none,
                   contentPadding: EdgeInsets.symmetric(vertical: 10),
                 ),
                 onChanged: (value) {print(value);},
                ),
              ),
            )
         ),
      ),



      body: SingleChildScrollView(
        child: Padding(
           padding: EdgeInsets.all(10),
          child: Column(
            children: [
  /* ======================== Search Bar =============================== */
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Ask cesta for",
                    prefixIcon: Icon(Icons.car_repair),
                    suffixIcon: Icon(Icons.check_circle),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                  ),
                  onChanged: (value) {
                    print(value);
                  },
                ),
              ),
              SizedBox(height: 20),


  /* ======================== First Container Section  =============================== */
              SingleChildScrollView(
              scrollDirection: Axis.horizontal,
             child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),

                    boxShadow: [ BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Icon
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.flight),
                      ),

                      SizedBox(height: 10),

                      Text("Today", style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text("Find Flight", style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 22,),

                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                      ),
                      ]
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.car_crash),
                      ),
                      SizedBox(height: 5,),

                      Text("Today", style: TextStyle(
                         fontSize: 12,
                         color: Colors.grey,
                        ),
                      ),
                      Text("Stay Spot", style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 22,),

                Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),

                        boxShadow: [BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                         ),
                        ]
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                           padding: EdgeInsets.all(12),
                           decoration: BoxDecoration(
                             color: Colors.green.shade100,
                             borderRadius: BorderRadius.circular(12),
                           ),
                          child: Icon(Icons.hotel),
                        ),
                        SizedBox(height: 5,),

                        Text("Today", style: TextStyle(
                           fontSize: 12,
                           color: Colors.grey,
                          ),
                        ),
                        Text("Stay Spot", style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                         ),
                        )
                      ],
                    ),
                  ),
                SizedBox(width: 22,),

                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                       ),
                      ]
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.location_city),
                      ),
                      SizedBox(height: 5,),

                      Text("Today", style: TextStyle(
                          fontSize: 12,
                          color:Colors.grey,
                        ),
                      ),
                      Text("Capital City", style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                    ],
                  ),
                ),
               ],
              ),
            ),
              SizedBox(height: 20,),


  /* ======================== First Container Section  =============================== */
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(Icons.flight_takeoff, size: 30),
                          ),

                          SizedBox(width: 8),

                          Text(
                            "Charter",
                            style: TextStyle(fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20),

                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(Icons.flight, size: 30),
                          ),

                          SizedBox(width: 8),

                          Text("Private Jet",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20),

                    Container(
                      padding: EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.local_shipping, size: 30),
                          ),

                          SizedBox(width: 8),

                          Text("Cargo",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
              SizedBox(height: 20,),


  /* ======================== First Container Section  =============================== */
              Form(
                key: formKey,
                child: Column(
                  children: [

 /***************************************************************************/
                    Padding(
                      padding: EdgeInsets.all(15),

                      child: TextFormField(
                        keyboardType: TextInputType.phone,
                        controller: PhoneControlar,

                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],

                        decoration: InputDecoration(
                          labelText: "phone number",
                          hintText: "Enter your phone number",

                          hintStyle: TextStyle(
                            color: Colors.pink,
                          ),

                          filled: true,
                          fillColor: Colors.grey.shade100,

                          prefixIcon: Icon(Icons.phone),

                          suffixIcon: Icon(
                            Icons.check,
                            color: Colors.green,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),

                          enabledBorder: OutlineInputBorder(
                           // borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              color: Colors.red,
                              width: 4,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 4,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter phone number";
                          } else if (!value.startsWith("01") || value.length != 11) {  // ! (not) → এর উল্টো মানে করে দেয়
                            return "Please enter valid BD number"; // value.startsWith("01") → চেক করে value কি "01" দিয়ে শুরু হয়েছে কিনা
                          }
                          return null;
                        },
                      ),
                    ),

 /***************************************************************************/

                    Padding(
                      padding: EdgeInsets.all(15),

                      child: TextFormField(
                        obscureText: true,
                        keyboardType: TextInputType.phone,
                        controller: PasswordControlar,

                        decoration: InputDecoration(
                          labelText: "Password",
                          hintText: "Enter your Password",

                          hintStyle: TextStyle(
                            color: Colors.pink,
                          ),

                          filled: true,
                          fillColor: Colors.grey.shade100,

                          prefixIcon: Icon(Icons.lock),

                          suffixIcon: Icon(
                            Icons.remove_red_eye,
                            color: Colors.green,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              color: Colors.red,
                              width: 4,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 4,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return "Please enter password";
                          }else if(value.length < 6){
                            return "Please corrent password";
                          }else{
                            return null;
                          }
                        },
                      ),
                    ),

                  ],
                ),
              ),

  /********************************************************************/
             SizedBox(
               height: 40,
               width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    print("Form is valid");
                    print("Phone: ${PhoneControlar.text}");
                    print("Password: ${PasswordControlar.text}");
                  } else {
                    print("Form is invalid");
                  }
                },
                 style: ElevatedButton.styleFrom(
                   backgroundColor: Colors.purple,
                   foregroundColor: Colors.white,
                 ),
                 child: Text("Submit", style: TextStyle(
                   fontSize: 20,
                   fontWeight: FontWeight.bold,
                   letterSpacing: 1,
                  ),
                 ),
               ),
             ),
            ],
          ),
        ),
      ),

    );
  }
}