import 'package:flutter/material.dart';

class CardLoad extends StatelessWidget {
  const CardLoad({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 17),child:Column (children:[ 
      const SizedBox(height: 16,),
      const Skelton(height: 185,width: double.infinity,),
      const Skelton(height: 28,width: double.infinity,),
      const Skelton(height: 18,width: double.infinity,),
      const Skelton(height: 22,width: double.infinity,)]));
  }
}
class Skelton extends StatelessWidget {
  const Skelton({
    Key? key,
    this.height,
    this.width,}):
    super(key: key);

  final double? height, width;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: EdgeInsets.symmetric(horizontal: 3,vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(8)),
    );
  }
}

class OrderLoad extends StatelessWidget {
  const OrderLoad({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 17),child: Column(children: [
      const SizedBox(height: 22,),
      const Skelton(height: 22,width: double.infinity,),
      const Skelton(height: 70),
      const Skelton(height: 22,),
      const Skelton(height: 21,),]
    ));
  }
}

class MenuLoad extends StatelessWidget {
  const MenuLoad({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 17),
                child:const Row(children: [
                  const Skelton(height: 94,width:94),
                  const Padding(padding: EdgeInsetsGeometry.all(3),child:Column(children: [
                    const Skelton(height: 23,width: 254),
                    const Row(children:[const SizedBox(height:32,width:174),const Skelton(height: 33,width: 80,),]),
                    const Row(children:[const Skelton(height: 19,width: 154,),const SizedBox(width: 100,height: 18,)])]))
    ]),);
  }
}