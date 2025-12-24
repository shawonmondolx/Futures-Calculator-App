import 'package:btc_calculator/app/Constant/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  // Encode query parameters for mailto (as per url_launcher documentation)
  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map(
          (MapEntry<String, String> e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
        )
        .join('&');
  }

  // Function to open email app
  Future<void> _sendEmail(BuildContext context) async {
    try {
      final Uri emailLaunchUri = Uri(
        scheme: 'mailto',
        path: 'cryptokinglazlow@gmail.com',
        query: encodeQueryParameters(<String, String>{
          'subject': 'Inquiry about Futures Calculator App',
          'body': 'Hello, I have a question regarding the app...',
        }),
      );

      if (!await launchUrl(emailLaunchUri)) {
        throw Exception('Could not launch $emailLaunchUri');
      }
    } catch (e) {
      print('Error launching email: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Could not open email app. Please check if you have an email client installed.',
            ),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // dark background
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Text('About', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // App Icon and Title
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Icon(Icons.info_outline, size: 40, color: Colors.black),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                'Futures Calculator',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Center(
              child: Text(
                'Version 1.0',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),
            SizedBox(height: 30),

            // About Card
            Card(
              color: Colors.grey[800],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'About the App',
                      style: TextStyle(color: Colors.greenAccent, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'The Futures Calculator app helps you calculate position size, leverage, liquidation price, and margin for crypto futures trading.',
                      style: AppTextStyles.bodyText(context),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Disclaimer Card
            Card(
              color: Colors.grey[800],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.amber,
                          size: 30,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Disclaimer',
                          style: TextStyle(color: Colors.amber, fontSize: 18),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'This calculator is provided for informational and educational purposes only. '
                      'Results shown are approximate and may not be 100% accurate due to market volatility, exchange rules, fees, funding rates, maintenance margin changes, or calculation limitations.\n\n'
                      'This app does NOT provide financial, investment, or trading advice. '
                      'All trading decisions are made at your own risk.\n\n'
                      'The developer is not responsible for any losses, liquidations, or damages resulting from the use of this app.\n\n'
                      'Always verify calculations directly on your exchange before placing trades. '
                      'Crypto futures trading involves high risk and may result in total loss of capital.',
                      style: AppTextStyles.bodyText(context),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            // Risk Awareness Section
            Text(
              'Risk Awareness',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.trending_up, color: Colors.greenAccent),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Volatility: Crypto futures markets can be highly volatile.',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.assessment, color: Colors.greenAccent),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Leverage: High leverage can lead to both significant gains and substantial losses.',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.amber),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Liquidation: Incorrect leverage or market moves can lead to liquidation.',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            // Send Email Button
            Center(
              child: ElevatedButton(
                onPressed: () => _sendEmail(context),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.greenAccent, // Text color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                  elevation: 5,
                  shadowColor: Colors.greenAccent.withOpacity(0.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.email, color: Colors.white),
                    SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        'Send Email to Developer',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Footer
            Center(
              child: Text(
                '© 2024 Futures Calculator | No financial advice',
                style: TextStyle(color: Colors.grey, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
