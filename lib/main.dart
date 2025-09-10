import 'package:flutter/material.dart';
import 'package:flutter_aepcore/flutter_aepcore.dart';

Future<void> main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}

// Root widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Form Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/form': (context) => FormPage(),
        '/thankyou': (context) => ThankYouPage(),
      },
    );
  }
}

// Common Drawer Widget
class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => Navigator.pushNamed(context, '/'),
          ),
          ListTile(
            leading: Icon(Icons.note_add),
            title: Text('Form'),
            onTap: () => Navigator.pushNamed(context, '/form'),
          ),
        ],
      ),
    );
  }
}

// Home Page
class HomePage extends StatefulWidget {
  @override
  HomepageWidget createState() => HomepageWidget();
}

class HomepageWidget extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Initialize Adobe SDK
    _initializeAEPMobileSdk();
  }

  Future<void> _initializeAEPMobileSdk() async {
    await MobileCore.setLogLevel(LogLevel.trace);
    await MobileCore.initializeWithAppId(
      appId: 'de3a66fdc88b/2a8b248a2bea/launch-b4cbc18092de-development',
    );
    print('✅ Adobe Mobile Core initiated');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Page')),
      drawer: AppDrawer(),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/form'),
          child: Text('Go to Form'),
        ),
      ),
    );
  }
}

// Form Page
class FormPage extends StatefulWidget {
  @override
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Page')),
      drawer: AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Name'),
                onSaved: (value) => name = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter your name' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                onSaved: (value) => email = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter your email' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Submit'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.pushNamed(context, '/thankyou');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Thank You Page
class ThankYouPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Thank You')),
      drawer: AppDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Thank you for submitting!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => false,
              ),
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
