import 'package:flutter/material.dart';
import '../models/celestial_body.dart';

class CelestialDetailScreen extends StatelessWidget {
  final CelestialBody body;

  const CelestialDetailScreen({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0D17),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: const Color(0xFF0B0D17),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: body.id,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      body.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: Color(0xFF161B33),
                        child: Icon(Icons.auto_awesome, size: 64, color: Colors.white54),
                      ),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black45,
                            Colors.transparent,
                            Color(0xFF0B0D17),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.indigoAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.indigoAccent.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          'Centro: ${body.center}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: Colors.indigoAccent.shade100,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade400),
                      const SizedBox(width: 6),
                      Text(
                        body.dateCreated,
                        style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade400),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    body.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.25,
                    ),
                  ),
                  if (body.keywords.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: body.keywords
                          .map(
                            (tag) => Chip(
                              label: Text(tag),
                              backgroundColor: const Color(0xFF161B33),
                              side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                              labelStyle: const TextStyle(fontSize: 12, color: Colors.white70),
                              visualDensity: VisualDensity.compact,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 20),
                  const Divider(color: Colors.white12),
                  const SizedBox(height: 16),
                  Text(
                    'Observações Científicas',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigoAccent.shade100,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    body.description,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.88),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}