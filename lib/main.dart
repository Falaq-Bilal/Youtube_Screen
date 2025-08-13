import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
main() {
  runApp(YoutubeScreen());
  
}
class YoutubeScreen extends StatelessWidget {
  const YoutubeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        floatingActionButton: FloatingActionButton(onPressed: (){}, 
        backgroundColor: Colors.white,
        mini: true,
        child: Icon(Icons.arrow_forward_ios, 
        color: Colors.black,),
        shape: CircleBorder(),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
        backgroundColor: Colors.white,
        
        drawer: Drawer(),
        appBar: AppBar(
          backgroundColor: Colors.white,
         scrolledUnderElevation: 0,
            
           // title: Text("Youtube" , style: TextStyle(fontWeight: FontWeight.bold),),
          actions: [
      
                Row(
                  children: [
                  
                    Image.network("data:image/png;base64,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" , height: 30,),
                    
                    Column(
                      children: [
                         SizedBox(height: 1,),
                         Text("                   PK" , style: TextStyle(fontSize: 10 , color: Colors.grey , fontWeight: FontWeight.bold),),
                         Text("YouTube" , style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold),)
                      ],
                    ),
                     
                    
                    SizedBox(width: 70,), 
                
                    Container(
                      height: 30,
                      width: 550,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade200, width: 2),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 10),
                
                          Text("Search"),
                
                          Spacer(),
                          Container(
                            height: 30,
                            width: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              ),
                              color: Colors.grey.shade200,
                            ),
                            child: Icon(Icons.search, size: 20),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(Icons.mic, size: 20),
                    ),
                    SizedBox(width: 50),
                
                    Container(
                      height: 30,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey.shade200,
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 7),
                          Icon(Icons.add, size: 20),
                          SizedBox(width: 10),
                          Text(
                            "Create",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12),
                
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(Icons.notifications_outlined, size: 22),
                    ),
                    SizedBox(width: 20),
                    Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        image: DecorationImage(
                          image: NetworkImage("data:image/jpeg;base64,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"),
                        ),
                
                        color: Colors.grey.shade200,
                      ),
                    ),
                  ],
                ),
              ],
            ),
        
        
        body: Row(
          children: [

            Container(
              width: 70,
              color: Colors.white,
              child: Column(
                children: [
                   Icon(Icons.home , color: Colors.black,), 
                  Center(
                    child: Text(
                      "Home",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 24),

                  Image.network(
                    "data:image/png;base64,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",
                    height: 30,
                    colorBlendMode: BlendMode.darken,
                  ),
                  SizedBox(height: 3),
                  Text(
                    "Shorts",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 24),

                  Image.network(
                    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAOEAAADhCAMAAAAJbSJIAAAAb1BMVEX///8AAAClpaVhYWErKyt0dHSEhITc3Nzl5eX19fW0tLSUlJTLy8uioqKAgIDr6+u4uLhNTU0jIyPz8/MyMjKLi4sMDAybm5scHBzExMRSUlJbW1tubm52dnY7OztGRkYWFhZHR0cwMDA/Pz/W1tYwXPK3AAAER0lEQVR4nO2d6XbaMBBGZVYDDgQISxIgbcn7P2N7UuNFTr1Jo/nc893fOqpuIYwlzYyNIYQQQgghhBBCCCGEEFGe1rOQrJ+CG75HYXkPbjgObDimIQ1pSEMaDtDwspuEZHcJbkgIIYQQQgjxzj5GZO/R8BB4M9iOg0fDlbbMt6xoSEMaqkNDGhb5/+PhZo7IxqMhIYQQQgghRIj5aH2dDoXrejTvprdYvWhv/jrzslq0Fxxpr7Yno7YfYOh0J3+8t/sYb9rrdODWRvBNe5VOvDULYh6rtafxAC7WXqEzcYPhVHuBzlzrBRfFsR/jofBRXHb97+kyH+jzRFmews/HsnZg/iUNX6PixlPLr2n2sHYPtDB/3B9Lf6kddnwM83knEIbsbuVYOyz7qNs+4uGQP0zXDqMhMDRMoSEwNEyhITA0TKEhMDRMoWEnFsvVqeN1ggMKhsnXRBef+eZ1hDd8nEv+SJynakV4w0s218x5rjaENyxcf0xC/DUGN1xMogIBTu6UDaM38WRQbcMoenadsQF9Q+m4AWAYnV9dJ60DwVA2bmAYSsYNEMMoOrlO/C9gDMXihqLh4V5WbLjg64ui4XOl5EYkbiga/vnIknNZUSJu6BqaxaWsGK1d56+gbGjMs6W48x031A3Nxu4l6Tlu6BsWkwn+svUaNxAMTWzHSJ9xA8LQmJmlOO6Q9doAiKFg3EAxlIsbMIZicQPI0OztJF0vcQPJUCZuYBmauf+4AWYoEDfgDE2yKyu63m/gGVbjhts5FaBhNW44nVNBGpqNx7iBaWjMyVLs3xAZ1dDMf5UVez/EwRpW4kbfqAFsaMWNvpsNZMNlaUfVNyziGtrljn3/QVjD17Jf/1IdVMO1Jdh/P4xpOLcLqh2uwiEN7WrOrct9BqBh/NMSdEtJwTNclvWim+NxDZyhXRLvfMUPZphYfmf39D4sQ/sI4+Lh6BvJ0N5O+EmXAjK0t4SerqBgDDcfZT9vaYsohnaMuHu7CsYw9Hy8VgLCUCBG5CAY2jFi6u961CAYftr7CM+pUeqGQjEiR9kwlooRObqGcjEiRzNzrxIjRFpSKBpePV+j/QOcDFof+4jvgDEUK7sAMRQsncEwlCx/QjCUiBE5AIbCbYv0DaVLSbUN5V92q2woXZpnlKtk5csrjYZhfm8WprldeMN92vvt1tSM0hMKHQfir+9psNZ2Kn0xPkfLcG+7YeePFBoCQ8MUGgJDwxQaAkPDFBoCQ8OUbNTQWrIX6+Fqh2Udy8N0IPNJdode37E8O1ypb92OSHaJXv8mlvxwZWht5/PuIvWJ1IVaq+mQXkYbF9480nByGRU4TobCsbjshv8MO+dleDT9Rm60F+hM4x/XUN9I9qDFo8qw3xY0bRas5pgPiZYFmsP9tWn9JPZ6bp4MkE7JnMut9nI7s+2a67hJTofZUDickiE9gRFCCCGEEEIIIYQQQiD5DRf/VsChuDfgAAAAAElFTkSuQmCC",
                    height: 25,
                  ),
                  SizedBox(height: 3),

                  Text(
                    "Subsriptions",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 24),
                  Image.network(
                    "data:image/png;base64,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",
                    height: 25,
                  ),
                  SizedBox(height: 3),
                  Text(
                    "You",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 24),
                  Icon(Icons.download, color: Colors.black),
                  SizedBox(height: 3),
                  Text(
                    "Downloads",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
           
            Expanded(child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [ SizedBox(height: 5,), 
                   Container(

                     color: Colors.white,
                     child: 
                     Padding(
                       padding: const EdgeInsets.symmetric(horizontal: 20),
                       child: SingleChildScrollView(
                         scrollDirection: Axis.horizontal,
                         child: Row(
                             children: [
                     
                               Container(
                                 width: 40,
                                 height: 30,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10),
                                   color: Colors.black
                                 ),
                                 child: Center(child: Text("All" , style: TextStyle(color: Colors.white),)),
                               ),
                               SizedBox(width: 15,
                               ), 
                           
                               Container(
                                 height: 30,
                                 width: 90,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10),
                                   color: Colors.grey.shade200, 
                                 ),
                                 child: Row(
                                   children: [
                                     SizedBox(width: 8,), 
                                     Icon(Icons.music_note_outlined , size: 20,), 
                                     SizedBox(width: 8,),
                                     Text("Music" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)
                                   ],
                                 ),
                               ),
                               SizedBox(width: 15,), 
                               Container(
                                 height: 30,
                                 width: 105,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10),
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Irshad Kamil" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                           
                               SizedBox(width: 15,), 
                           
                               Container(
                                 height: 30,
                                 width: 150,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10),
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Pritam Chakraborty" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                           
                               SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width: 60,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10),
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Mixes" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                           
                               SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width: 70,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10), 
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("T-Series" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                                 SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width: 70,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10), 
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("News" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                           
                               SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width:140 ,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10), 
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Pakistani Dramas" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                               SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width: 70,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10), 
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Dramedy" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                               SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width: 90,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10), 
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Atif Aslam" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                               SizedBox(width: 15,),
                               Container(
                                 height: 30,
                                 width: 140,
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(10), 
                                   color: Colors.grey.shade200,
                                 ),
                                 child: Center(child: Text("Mountain Passes" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 15),)),
                               ),
                           
                             ],
                           ),
                       ),
                       ),
                     ),
                       Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.all(8),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 25,), 
                                      Stack(
                                        children:[ Container(
                                          height: 180,
                                          width: 300,
                                          decoration: BoxDecoration( borderRadius:BorderRadius.circular(8) , image:  DecorationImage(image: NetworkImage("https://template.canva.com/EAE5pB1Y1-M/1/0/800w-6z8xe2_lbGE.jpg" , ) , fit: BoxFit.cover)),
                                          
                                          
                                        ),
                                        Positioned(
                                          bottom:6,
                                          right: 6,
                                          child:  Container(
                                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(color: Colors.black , borderRadius: BorderRadius.circular(4)),
                                            child: Text("15:18" ,style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),),
                                          ))
                                     ] ),
                                      SizedBox(height: 12,),

                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          CircleAvatar(
                                            radius: 20,
                                            backgroundImage: AssetImage("assets/youtube_dp.jpg")
                                          ),
                                        
                                      
                                    SizedBox(width: 10,),
                                      Expanded(child:
                                      Text("Weekend Vlog✨| Cafe Hopping | \n Sunset Walk🌅" , style: TextStyle(fontSize: 14 , fontWeight: FontWeight.bold),)

                                      
                                 
                                     ) ,
                                     ] ) ,
                                     SizedBox(height: 5,),
                                     Text("              Aesthetic Life" , style: TextStyle(fontSize: 13 , color: Colors.grey.shade600),),
                                     SizedBox(height: 3,),
                                     Text("              25K views • 1 day ago" , style: TextStyle(fontSize: 13 , color: Colors.grey.shade600,),)
                                   
                                     ],
                                  );
                           
                      
                      },
                    ),
                  ),
                 ])) 
          ],
        ),
      ),
    );
  }
}