import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
   const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState()=> _CurrencyConverterMaterialPageState();
  }

class _CurrencyConverterMaterialPageState extends State<CurrencyConverterMaterialPage> {
  double result = 0.0;
     final textController = TextEditingController();
  void convert(){
      result = double.parse(textController.text) * 277.50;
      // print(result);
    setState(() {});
  }
  @override
  Widget build(BuildContext context) { 
final border=OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromRGBO(68, 207, 203, 1),
                    width: 2.0,
                    style: BorderStyle.solid,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                  borderRadius: BorderRadius.circular(20),
                );


    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Converter'),
        centerTitle: true,
        backgroundColor:  Color.fromRGBO(61, 147, 190, 1),
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
        ),
        elevation: 10.0,
        shadowColor: Color.fromRGBO(34, 72, 112,255),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          side: BorderSide(
            color: Color.fromRGBO(68, 207, 203, 1),
            width: 2.0,
            style: BorderStyle.solid,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
      ),



      backgroundColor: Color.fromRGBO(34, 72, 112,255),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
              
             Text(
               'PKR ${result.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: Colors.white,
                ),
              ),
            

            Container(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: textController,
                style: TextStyle(
                  color: Color.fromRGBO(34, 72, 112,255),
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter Amount In USD(Doller): ',
                  hintStyle: TextStyle(
                    color: Color.fromRGBO(34, 72, 112,255),
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold,
                  ),
                  suffixIcon: Icon(Icons.monetization_on_outlined),
                  suffixIconColor: Color.fromRGBO(34, 72, 112,255),
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                  // signed: true,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                top: 20,
                ),
              child: ElevatedButton(onPressed:convert, 
              
              // style: ButtonStyle(
              //   backgroundColor: WidgetStatePropertyAll( Color.fromRGBO(61, 147, 190, 1)),
              //   foregroundColor: WidgetStatePropertyAll(Colors.white),
              //   elevation: WidgetStatePropertyAll(15.0),
              //   shape: WidgetStatePropertyAll(
              //     RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(10),
              //     ),
              //   ),
                
              // ),
              style:ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 27.0,vertical: 2.0),
                backgroundColor: Color.fromRGBO(61, 147, 190, 1),
                foregroundColor: Colors.white,
                elevation: 15.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                    color: Color.fromRGBO(68, 207, 203, 1),
                    width: 2.0,
                    style: BorderStyle.solid,
                    strokeAlign: BorderSide.strokeAlignInside,
                  ),
                ),
              ),
              
              
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 27.0,vertical: 2.0),
                // color: Colors.redAccent,
                child: Text(
                  'Convert',
                  style: TextStyle(
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                    ),
                  ),
              ),
                ),
            ),
          ],
        ),
      ),
    );
}

}