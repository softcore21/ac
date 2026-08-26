import 'package:ac/core/utils/app_export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Customer? customer;

  @override
  void initState() {
    super.initState();
    _loadCustomer();
  }

  void _loadCustomer() {
    final data = Customer.fromJson(AppPreferences.instance.loginData);
    setState(() {
      customer = data;
    });
  }

  Future<void> showLogoutDialog(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: false, // prevents accidental close
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );

    /// User pressed logout
    if (shouldLogout == true) {
      /// Clear navigation stack
      Navigator.pop(context);

      /// Call logout logic
      _logout();
    }
  }

  /// LOGOUT
  Future<void> _logout() async {
    await AppPreferences.instance.clearAll(); // clear all saved data

    if (!mounted) return;

    AppNavigator.pushAndRemoveUntil(AppRoutes.login, (_) {
      return false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final userName = customer?.customerName ?? "User";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        elevation: 0,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.shopping_cart),
          //   onPressed: () => AppNavigator.push(AppRoutes.cartScreen),
          // ),
          // SizedBox(width: 5,),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => showLogoutDialog(context),
          ),
        ],
      ),

      /// FAB SCANNER
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AppNavigator.push(AppRoutes.scanner);
        },
        child: const Icon(Icons.qr_code_scanner),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            /// Welcome Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xff0B63CE), Color(0xff1A73E8)],
                ),
              ),
              child: Text(
                "Welcome, $userName 👋",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// Optional content placeholder
            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(Icons.qr_code_scanner),
                title: const Text("Open Scanner"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  AppNavigator.push(AppRoutes.scanner);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
