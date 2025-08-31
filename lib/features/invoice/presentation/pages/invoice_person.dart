import 'package:flutter/material.dart';
import 'package:flutter_application_blog_app/core/theme/app_pallete.dart';
import 'package:flutter_application_blog_app/core/theme/widget_size.dart';
import 'package:flutter_application_blog_app/features/auth/presentation/widgets/auth_field.dart';
import 'package:flutter_application_blog_app/features/invoice/presentation/widgets/invoice_status.dart';

class InvoicePerson extends StatefulWidget {
  // final String userImageUrl;

  const InvoicePerson({super.key});

  @override
  State<InvoicePerson> createState() => _InvoicePersonState();
}

class _InvoicePersonState extends State<InvoicePerson> {
  final formKey = GlobalKey<FormState>();
  final searchController = TextEditingController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Padding(
          padding: EdgeInsets.all(20),
          child: Text('abcde'),
        ),
        actions: [
          CircleAvatar(
            radius: 50, // controls avatar size inside FAB
            backgroundImage: NetworkImage(
                "https://images.pexels.com/photos/1702373/pexels-photo-1702373.jpeg"),

            backgroundColor: Colors.transparent, // no white background
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SearchBar(
                controller:searchController,
                leading:const  Icon(Icons.search),
                ),
              Flexible(
                child: SizedBox(width: 20),
              ),
              Flexible(
                child: FloatingActionButton(
                  onPressed: () {
                    // action (e.g., open profile)
                  },
                  child: const CircleAvatar(
                    child: Text('hello'),
                    radius: 50, // controls avatar size inside FAB
                    backgroundImage: NetworkImage(
                        "https://images.pexels.com/photos/1702373/pexels-photo-1702373.jpeg"),
                    backgroundColor: Colors.transparent, // no white background
                  ),
                ),
              ),
            ],
          ),

          // const InvoiceStatusWidget(
          //   cardUpperText: 'Text1',
          //   rightText: '+abcdefgh',
          //   cardLowerText: 'Text2',
          //   cardPrice: '\$12345',
          //   cardStatus: 'cardStatus',
          // ),
        ],
      ),
    );
  }
}
