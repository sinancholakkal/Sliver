import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,

            toolbarHeight: 80,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Welcome back!",
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Sinan",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.notification_add_outlined,
                        size: 28,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverAppBar(
            backgroundColor: Colors.deepPurple,
            expandedHeight: 200,
            floating: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "\$5,270.00",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Current Balance",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              title: Text("Wallet",style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold
              ),),
              centerTitle: true,
            ),
          ),
          SliverAppBar(
            backgroundColor: Colors.white,
            expandedHeight: 140,
            toolbarHeight: 140,
         
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Quick actions",style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold
                  ),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildWidget(icon: Icons.send, title: "Send"),
                      buildWidget(icon: Icons.list_alt_rounded, title: "Requist"),
                      buildWidget(icon: Icons.add, title: "TopUp")
                    ],
                  )
                  
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            
            child: Padding(padding: EdgeInsetsGeometry.all(16),
            child: Text("Recent Transactions",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18
            ),),),
          ),
          SliverList(delegate: SliverChildBuilderDelegate((context, index) {
            return Card(child: ListTile(
              leading: CircleAvatar(),
              trailing: Text("+1998"),
              title: Text(""),
            ),);
          },
          childCount: 20)),
          SliverFillRemaining(
            child: Card(child: Center(child: Text("Explore new"))),
          ),
        ],
      ),
    );
  }
  Widget buildWidget({required IconData icon, required String title}){
    return Column(
      children: [
        CircleAvatar(
           radius: 30,
          child: Icon(icon,size: 28,),
        ),
        Text("Send",style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold
        ),)
      ],
    );
  }
}
