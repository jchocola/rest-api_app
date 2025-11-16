import 'package:api_client/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  static const methods = [
    (
      feature: "GET",
      supported: "✅",
      // totalAmount: r"$250.00",
      // paymentMethod: "Credit Card",
    ),
    (
      feature: "POST",
      supported: "✅",
      // totalAmount: r"$150.00",
      // paymentMethod: "PayPal",
    ),
    (
      feature: "PUT",
      supported: "✅",
      // totalAmount: r"$350.00",
      // paymentMethod: "Bank Transfer",
    ),
    (
      feature: "PATCH",
      supported: "✅",
      // totalAmount: r"$450.00",
      // paymentMethod: "Credit Card",
    ),
    (
      feature: "DELETE",
      supported: "✅",
      // totalAmount: r"$550.00",
      // paymentMethod: "PayPal",
    ),
    (
      feature: "OPTIONS",
      supported: "✅",
      //totalAmount: r"$200.00",
      // paymentMethod: "Bank Transfer",
    ),
    (
      feature: "HEAD",
      supported: "✅",
      // totalAmount: r"$300.00",
      // paymentMethod: "Credit Card",
    ),


  //////////////////// RESPONSE ///////////////////////
     (
      feature: "BODY (JSON)",
      supported: "✅",
      // totalAmount: r"$300.00",
      // paymentMethod: "Credit Card",
    ),
      (
      feature: "BODY (XML)",
      supported: "🚫 soon",
    ),

      (
      feature: "RESPONSE (JSON)",
      supported: "✅",
    ),
       (
      feature: "RESPONSE (IMAGE)",
      supported: "🚫 soon",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: 'App Features'),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * 0.8,
      width: double.infinity,
      child: ShadTable.list(
        header: const [
          ShadTableCell.header(child: Text('Features')),
          ShadTableCell.header(child: Text('Supported')),
          //ShadTableCell.header(child: Text('Method')),
          // ShadTableCell.header(
          //   alignment: Alignment.centerRight,
          //   child: Text('Amount'),
          // ),
        ],
        children: methods.map(
          (invoice) => [
            ShadTableCell(
              child: Text(
                invoice.feature,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            ShadTableCell(child: Text(invoice.supported)),
            // ShadTableCell(child: Text(invoice.paymentMethod)),
            // ShadTableCell(
            //   alignment: Alignment.centerRight,
            //   child: Text(invoice.totalAmount),
            // ),
          ],
        ),
      ),
    );
  }
}
