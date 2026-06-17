import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../vocabulary_provider.dart';
import 'add_word_sheet.dart';

class VocabularyScreen extends ConsumerWidget {
  const VocabularyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vocabularyAsyncValue = ref.watch(vocabularyProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LingoBreeze'),
      ),
      body: vocabularyAsyncValue.when(
        loading: () => ListView.builder(
          itemCount: 6,
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) => Shimmer.fromColors(
            baseColor: colorScheme.surface,
            highlightColor: colorScheme.surface.withOpacity(0.5),
            child: Container(
              height: 120,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        error: (error, stack) => Center(child: Text('Error: $error', style: const TextStyle(color: Colors.redAccent))),
        data: (words) {
          if (words.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_book_rounded, size: 80, color: colorScheme.surface)
                      .animate().scale(delay: 200.ms, duration: 500.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 16),
                  Text("You haven't saved any words yet.",
                      style: TextStyle(fontSize: 16, color: Colors.grey[400])),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _showAddSheet(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Your First Word', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.2),
                ],
              ),
            );
          }

          return RefreshIndicator(
            color: colorScheme.primary,
            backgroundColor: colorScheme.surface,
            onRefresh: () async => ref.invalidate(vocabularyProvider),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: words.length,
              itemBuilder: (context, index) {
                final word = words[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  color: colorScheme.surface,
                  elevation: 4,
                  shadowColor: Colors.black.withOpacity(0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.white.withOpacity(0.05)),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {},
                    splashColor: colorScheme.primary.withOpacity(0.1),
                    highlightColor: colorScheme.primary.withOpacity(0.05),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: colorScheme.primary.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text('EN', style: TextStyle(color: colorScheme.primary, fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 12),
                              Text(word.word, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Divider(height: 1, color: Colors.white.withOpacity(0.1)),
                          ),
                          Text('Meaning: ${word.meaning}', style: TextStyle(fontSize: 15, height: 1.4, color: Colors.grey[300])),
                          const SizedBox(height: 4),
                          Text('Translation: ${word.translation}', style: TextStyle(fontSize: 15, color: Colors.grey[500], fontStyle: FontStyle.italic)),
                        ],
                      ),
                    ),
                  ),
                ).animate()
                    .fade(duration: 400.ms)
                    .slideY(begin: 0.1, duration: 400.ms, curve: Curves.easeOutQuad, delay: (index * 50).ms);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Word', style: TextStyle(fontWeight: FontWeight.bold)),
      ).animate().scale(delay: 500.ms),
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const AddWordSheet(),
    );
  }
}