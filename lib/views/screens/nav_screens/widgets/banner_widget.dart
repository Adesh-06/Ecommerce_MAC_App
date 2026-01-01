import 'package:flutter/material.dart';

import '../../../../controllers/banner_controller.dart';
import '../../../../models/banner.dart';
class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  late Future<List<BannerModel>> futureBanners;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    futureBanners = BannerController().loadBanners();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Container(

        width:MediaQuery.of(context).size.width,
        height:MediaQuery.of(context).size.height*0.22,
        decoration:BoxDecoration(
          color:Color(0xFFF7F7F7),

          //color:Colors.red,
          borderRadius:BorderRadius.circular(6),
        ),
        child:  FutureBuilder(
          future: futureBanners,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error :${snapshot.error}'));
            }else if(!snapshot.hasData || snapshot.data!.isEmpty){
              return Center(
                child:Text('No Banners'),
              );
            }else{
              final banners=snapshot.data!;
              return PageView.builder(
                  itemCount:banners.length,
                  itemBuilder: (context,index){
                    final banner=banners[index];
                    print("Banner URL: ${banner.image}");
                    return Padding(
                      padding: const EdgeInsets.all(4.0),

                      child: Image.network(
                        banner.image,

                        fit: BoxFit.cover,
                      ),
                    );

                  }
              );
            }
          },
        )
        ,
      ),
    );
  }
}
