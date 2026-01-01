import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mac_store_app/views/screens/detail/screens/inner_category_screen.dart';
import 'package:mac_store_app/views/screens/nav_screens/widgets/reusable_text_widget.dart';
import '../../../../controllers/category_controller.dart';
import '../../../../models/category.dart';
class CategoryItemWidget extends StatefulWidget {
  const CategoryItemWidget({super.key});

  @override
  State<CategoryItemWidget> createState() => _CategoryItemWidgetState();
}

class _CategoryItemWidgetState extends State<CategoryItemWidget> {
  late Future<List<Category>> futureCategories;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      futureCategories=CategoryController().loadCategories();
    });

  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:CrossAxisAlignment.start,
      children: [
       const  ReusableTextWidget(title: "Categories", subtitle:'view all'),
        FutureBuilder(

            future: futureCategories,
            builder: (context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return Center(child:CircularProgressIndicator());
              }else if(snapshot.hasError){
                return  Center(
                  child:Text('Erro :${snapshot.error}'),
                );
              }else if(!snapshot.hasData || snapshot.data!.isEmpty){
                return const Center(
                  child:Text('No Categories'),
                );
              }else{
                final categories=snapshot.data!;
                return GridView.builder(
                   shrinkWrap:true,
                    physics:const  NeverScrollableScrollPhysics(),
                    itemCount:categories.length,
                    gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,mainAxisSpacing:6,crossAxisSpacing:8),
                    itemBuilder: (context,index){
                      final category=categories[index];
                      return InkWell(
                        onTap:(){
                          Navigator.push(context,MaterialPageRoute(builder: (context){
                             return InnerCategoryScreen(category: category);
                          }));
                        },
                        child: Column(
                          mainAxisSize:MainAxisSize.min,
                          children: [
                            Expanded(child: SizedBox(
                                height:50,
                                width:50,
                                child: Image.network(
                                  category.image,fit:BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(Icons.broken_image, size: 50),
                                )
                            )),
                            const SizedBox(height:4),
                            Text(category.name,style:GoogleFonts.quicksand(
                              fontWeight:FontWeight.bold,
                              fontSize:14
                            ),),
                          ],
                        ),
                      );
                    }
                );
              }
            }
        ),
      ],
    );
  }
}
