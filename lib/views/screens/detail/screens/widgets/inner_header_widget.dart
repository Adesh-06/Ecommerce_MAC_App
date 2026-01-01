import 'package:flutter/material.dart';
class InnerHeaderWidget extends StatelessWidget {
  const InnerHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height * 0.14,
      // height:120,
      child: Stack(
        children: [
          Image.asset(
            'assets/icons/searchBanner.jpeg',
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
          ),
          Positioned(
              left:3,
              top:50,
              child:IconButton(onPressed: (){
                Navigator.of(context).pop();
              }, icon: Icon(Icons.arrow_back,color:Colors.white,))),
          Positioned(
            left: 52,
            top: 50,
            child: SizedBox(
              width: 250,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Enter Text',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF7F7F7F),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  prefixIcon: Image.asset('assets/icons/searc1.png'),
                  suffixIcon: Image.asset('assets/icons/cam.png'),
                  fillColor: Colors.grey.shade200,
                  filled: true,
                  focusColor: Colors.black,
                ),
              ),
            ),
          ),
          Positioned(
            left:314,
            top:58,
            child: Material(
              type:MaterialType.transparency,
              child:InkWell(
                onTap: (){},
                child: Ink(
                  width:31,
                  height:31,
                  decoration:BoxDecoration(
                      image:DecorationImage(image: AssetImage('assets/icons/bell.png'))
                  ),
                ),
              ),
            ),

          ),
          Positioned(
              left:361,
              top:58,
              child: Material(
                type:MaterialType.transparency,
                child:InkWell(
                  onTap: (){},
                  child:Ink(
                    height:31,
                    width:31,
                    decoration:BoxDecoration(
                        image:DecorationImage(image: AssetImage('assets/icons/message.png'))
                    ),
                  ),
                ),
              )
          )
        ],
      ),
    );
  }
}
