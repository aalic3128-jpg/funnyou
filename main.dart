import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyProfile()));
}

class MyProfile extends StatefulWidget {
  @override
  _MyProfileState createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  // အချက်အလက်များ
  String name = 'လိလိ';
  String message = 'မေးခွန်းတစ်ခုခု မေးကြည့်ပါ';
  int count = 0;

  // မေးခွန်းနဲ့ အဖြေများ (ဒီနေရာမှာ အလွယ်တကူ ထပ်ထည့်လို့ရပါတယ်)
  Map<String, String> qAndA = {
    "မင်းဘယ်သူလဲ": "မင်းကိုယ်မင်းတောင်သိလို့လား 🦸‍♂️",
    "မင်း ဘာလုပ်တတ်လဲ": "အိပ်တယ်။စားတယ်",
    "မင်း အသက်ဘယ်လောက်လဲ": "အမြဲ၁၈နှစ်",
    "Hi": "ဟယ်လို! မင်္ဂလာပါ၊ မင်းအတွက်မြေတွင်းရှိတယ်",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile & Bot'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              // ပုံ
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  'https://i.postimg.cc/JhHpdW4Z/chan-sunyein-1780577969-3912094008214737613-27328080142.jpg',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20),

              // နာမည်ပြောင်းရန်
              TextField(
                decoration: InputDecoration(
                  labelText: 'နာမည်အသစ်ရိုက်ပါ',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => name = value),
              ),
              SizedBox(height: 10),

              // Bot မေးခွန်းမေးရန်
              TextField(
                decoration: InputDecoration(
                  labelText: 'မေးခွန်းမေးပါ',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    if (qAndA.containsKey(value)) {
                      message = qAndA[value]!;
                    } else {
                      message = "မင်းမေးချင်တာမေးပါ";
                    }
                  });
                },
              ),
              SizedBox(height: 20),

              // ရလဒ်များ
              Text(
                '$name ပြောသည်:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                '"$message"',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.deepPurple,
                  fontStyle: FontStyle.italic,
                ),
              ),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () => setState(() => count++),
                child: Text('နှိပ်ပါ ($count)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
