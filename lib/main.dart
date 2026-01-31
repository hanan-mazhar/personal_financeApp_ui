import 'package:flutter/material.dart';

void main() {
  runApp(FinanceBuilder());
}

class FinanceBuilder extends StatelessWidget {
  FinanceBuilder({super.key});
  List<Map<String, dynamic>> expense = [
    {
      'title': 'Groceries',
      'date': '25 Jan 2026',
      'amount': 1200,
      'type': 'expense',
    },
    {
      'title': 'Salary',
      'date': '24 Jan 2026',
      'amount': 25000,
      'type': 'income',
    },
    {
      'title': 'Electricity Bill',
      'date': '23 Jan 2026',
      'amount': 1800,
      'type': 'expense',
    },
    {
      'title': 'Freelance Work',
      'date': '22 Jan 2026',
      'amount': 6000,
      'type': 'income',
    },
    {
      'title': 'youtube earning',
      'date': '21 Jan 2026',
      'amount': 10000,
      'type': 'income',
    },
    {
      'title': 'youtube earning',
      'date': '21 Jan 2026',
      'amount': 10000,
      'type': 'income',
    },
    {
      'title': 'youtube earning',
      'date': '21 Jan 2026',
      'amount': 10000,
      'type': 'income',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'finance builder', home: Scaffold(
      appBar: AppBar(
        title: Text('Finance Tracker Ui',style: TextStyle(
          fontSize: 30,
          color: Colors.cyanAccent,
          fontWeight: FontWeight.bold,
        ),),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient:LinearGradient(colors: [const Color.fromARGB(255, 12, 172, 34),const Color.fromARGB(255, 146, 221, 7)],
          begin: Alignment.bottomCenter)
        ),
        child: ListView.separated(
          padding: EdgeInsets.all(16),
          separatorBuilder: (context,index){
            
            return SizedBox(height: 6,);
          },
          itemCount: expense.length,
          itemBuilder: (context,index){
            final list = expense[index];
            final isIncome = list['type'] == 'income';
            return Container(
                  // margin: EdgeInsets.fromLTRB(20, 10, 20, 0),
                  // padding: EdgeInsets.all(16),
              child: Card(
                  color: isIncome ? Colors.green.shade100 : Colors.red.shade100,
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  
                ),
                child:Container(
                  padding: EdgeInsets.all(13),
               
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(list['title'],style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold
              
                          ),),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(list['date']),
                              SizedBox(width: 10,),
                              Text('-'),
                              SizedBox(width: 7,),
                              Text(list['type'])
                            ],
                          ),
                         
              
                  
                        ],
                      ),
                       Text('${isIncome ? '+':'-'}${list['amount']}',style: TextStyle(
                        color: isIncome ? Colors.lightGreen : Colors.redAccent
                       ),)
                  
                    ],
                  ),
                ) ,
              ),
            );
          },
        ),
      ),
    ));
  }
}
