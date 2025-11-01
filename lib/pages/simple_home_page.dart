import 'package:flutter/material.dart';
import 'package:mydj/pages/akun_page.dart';
import 'lihat_jurnal_page.dart';
import 'buat_jurnal_page.dart';
import 'tentang_aplikasi_page.dart';

class SimpleHomePage extends StatefulWidget
{
  const SimpleHomePage({super.key, required this.title});
  final String title;
  @override
  State<StatefulWidget> createState()
  {
    return _SimpleHomePageState();
  }
}

class _SimpleHomePageState extends State<SimpleHomePage>
{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(

          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo_kemdikbud.png', width: 200, height: 200,),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: ()=>{_openLihatJurnalPage(context)}, child: Text("Lihat Jurnal")),
                  SizedBox(width: 20),
                  ElevatedButton(onPressed: ()=>{_openBuatJurnalPage(context)}, child: Text("Buat Jurnal"))
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: ()=>{_openAkunPage(context)}, child: Text("Akun")),
                  SizedBox(width: 20),
                  ElevatedButton(onPressed: ()=>{_openTentangAplikasiPage(context)}, child: Text("Tentang Aplikasi"))
                ],
              ),
            ],
          ),
        )
    );
  }

  void _openLihatJurnalPage(BuildContext context)
  {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => LihatJurnalPage(title: 'Lihat Jurnal')
        ),
    );
  }
  
  void _openBuatJurnalPage(BuildContext context)
  {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => BuatJurnalPage(title: "Buat Jurnal")
        ),
    );
  }
  
  void _openAkunPage(BuildContext context)
  {
    Navigator.push(
        context, 
        MaterialPageRoute(builder: (context) => AkunPage(title: "Akun Page"))
    );
  }

  void _openTentangAplikasiPage(BuildContext context)
  {
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => TentangAplikasiPage(title: "Tentang Aplikasi"))
    );
  }
}