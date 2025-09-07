// home_landing_page.dart
import 'package:flutter/material.dart';
import 'package:authentication/services/crud_services.dart';  // Import CRUD service
import 'package:authentication/models/service_provider.dart';  // Import model

class HomeLandingPage extends StatefulWidget {
  const HomeLandingPage({super.key});

  @override
  State<HomeLandingPage> createState() => _HomeLandingPageState();
}

class _HomeLandingPageState extends State<HomeLandingPage> {
  final CRUDService _crudService = CRUDService();  // CRUDService instance
  late List<ServiceProvider> _providers;

  @override
  void initState() {
    super.initState();
    _providers = _crudService.getProviders();  // Fetch initial data
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        titleSpacing: 16,
        title: Row(
          children: [
            const Icon(Icons.home_repair_service_outlined, color: Colors.blue),
            const SizedBox(width: 8),
            Text(
              'ServiceHub',
              style: TextStyle(
                color: Colors.blue.shade700,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const Login())),
            child: const Text('Sign In'),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => RegisterPage())),
              child: const Text('Join as Provider'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------- HERO ---------- (same as before)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1C62E3), Color(0xFF10A86F)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    children: [
                      Text(
                        'Find Trusted Local Service Providers',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Connect with verified professionals for home services, repairs, and '
                        'maintenance. Quality work, guaranteed.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 16, height: 1.4),
                      ),
                      const SizedBox(height: 28),

                      // --- Search Bar Row ---
                      _SearchBar(),

                      const SizedBox(height: 18),
                      const _PopularServicesChips(),
                    ],
                  ),
                ),
              ),
            ),
            // ---------- BROWSE SERVICES ----------
            _SectionTitle(title: 'Browse Services',
              subtitle: 'Find the right professional for any job around your home'),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _ServicesGrid(providers: _providers), // Pass providers to ServicesGrid
              ),
            ),
            const SizedBox(height: 16),
            
            // ---------- Add Provider Button ----------
            ElevatedButton(
              onPressed: () {
                // Example: Add a new provider
                setState(() {
                  _crudService.addProvider(ServiceProvider(
                    name: 'New Provider', 
                    service: 'Plumbing', 
                    rating: 5.0, 
                    location: 'San Francisco',
                  ));
                  _providers = _crudService.getProviders();  // Update the list
                });
              },
              child: const Text("Add New Provider"),
            ),
          ],
        ),
      ),
    );
  }
}

// Updated ServicesGrid to accept a list of providers
class _ServicesGrid extends StatelessWidget {
  final List<ServiceProvider> providers;

  const _ServicesGrid({required this.providers});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int cross = 2;
    if (width > 600) cross = 3;
    if (width > 900) cross = 5;

    return GridView.builder(
      itemCount: providers.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cross,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final provider = providers[index];
        return _ServiceCard(
          icon: Icons.home_repair_service_outlined,
          title: provider.service,
          providers: 1, // Update accordingly
        );
      },
    );
  }
}
