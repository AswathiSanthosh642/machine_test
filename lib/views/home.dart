import 'package:flutter/material.dart';
import 'package:machine_test/controllers/show_controllers.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    // Fetch data after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShowControllers>().getShows();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('Movies'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: Consumer<ShowControllers>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(controller.errorMessage!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => controller.getShows(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (controller.shows.isEmpty) {
            return const Center(child: Text('No movies available.'));
          }

          return ListView.builder(
            itemCount: controller.shows.length,
            itemBuilder: (context, index) {
              final show = controller.shows[index];
              return ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: show.image?.medium != null
                      ? Image.network(
                          show.image!.medium!,
                          width: 50,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported),
                        )
                      : const Icon(Icons.tv, size: 40),
                ),
                title: Text(
                  show.name ?? 'Unknown Movie',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(show.genres?.join(', ') ?? 'No Genre'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text(show.rating?.average?.toString() ?? 'N/A'),
                  ],
                ),
                onTap: () {
                  // Navigate to details
                },
              );
            },
          );
        },
      ),
    );
  }
}
