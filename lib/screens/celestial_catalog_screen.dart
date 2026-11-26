import 'package:flutter/material.dart';
import '../models/celestial_body.dart';
import '../services/astrophysics_service.dart';
import 'celestial_detail_screen.dart';

class CelestialCatalogScreen extends StatefulWidget {
  const CelestialCatalogScreen({super.key});

  @override
  State<CelestialCatalogScreen> createState() => _CelestialCatalogScreenState();
}

class _CelestialCatalogScreenState extends State<CelestialCatalogScreen> {
  final AstrophysicsService _service = AstrophysicsService();

  List<CelestialBody> _bodies = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadBodies();
  }

  Future<void> _loadBodies() async {
    setState(() {
      _isLoading = _bodies.isEmpty;
      _errorMessage = null;
    });

    try {
      final results = await _service.fetchCelestialBodies();
      if (!mounted) return;
      setState(() {
        _bodies = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
      if (_bodies.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_errorMessage!)),
        );
      }
    }
  }

  void _openDetails(CelestialBody body) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CelestialDetailScreen(body: body),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0D17),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111528),
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.indigoAccent),
            SizedBox(width: 10),
            Text(
              'Catálogo Astrofísico',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Atualizar catálogo',
            onPressed: _loadBodies,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: Colors.indigoAccent),
            SizedBox(height: 16),
            Text(
              'Sincronizando telescópios da NASA...',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null && _bodies.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.public_off, size: 56, color: Colors.redAccent),
              const SizedBox(height: 14),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 15),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                ),
                onPressed: _loadBodies,
                icon: const Icon(Icons.replay),
                label: const Text('Tentar novamente'),
              ),
            ],
          ),
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: RefreshIndicator(
          color: Colors.indigoAccent,
          onRefresh: _loadBodies,
          child: _bodies.isEmpty
              ? ListView(
                  children: const [
                    SizedBox(height: 120),
                    Center(child: Text('Nenhum registro astrofísico encontrado.')),
                  ],
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  itemCount: _bodies.length,
                  itemBuilder: (context, index) {
                    final body = _bodies[index];
                    return _CelestialBodyCard(
                      body: body,
                      onTap: () => _openDetails(body),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class _CelestialBodyCard extends StatelessWidget {
  final CelestialBody body;
  final VoidCallback onTap;

  const _CelestialBodyCard({
    required this.body,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: const Color(0xFF151A30),
      elevation: 6,
      shadowColor: Colors.black54,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.indigoAccent.withValues(alpha: 0.2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: body.id,
              child: SizedBox(
                height: 200,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      body.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const ColoredBox(
                          color: Color(0xFF1C223D),
                          child: Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.indigoAccent,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: Color(0xFF1C223D),
                        child: Icon(Icons.blur_on, size: 48, color: Colors.white38),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          body.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    body.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Captura: ${body.dateCreated}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.grey.shade400,
                        ),
                      ),
                      const Row(
                        children: [
                          Text(
                            'Explorar',
                            style: TextStyle(
                              color: Colors.indigoAccent,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 12,
                            color: Colors.indigoAccent,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}