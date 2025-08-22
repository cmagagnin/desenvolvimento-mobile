import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const BuscaReqresApp());

class BuscaReqresApp extends StatelessWidget {
  const BuscaReqresApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFF4F46E5);

    return MaterialApp(
      title: 'Busca de Usuário',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final _idCtrl = TextEditingController();
  bool _loading = false;
  User? _user;
  String? _inlineError;

  @override
  void dispose() {
    _idCtrl.dispose();
    super.dispose();
  }

  Future<void> _buscar() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final id = int.parse(_idCtrl.text.trim());

    setState(() {
      _loading = true;
      _inlineError = null;
      _user = null;
    });

    try {
      final url = Uri.parse('https://reqres.in/api/users/$id');
      final resp = await http.get(
        url,
        headers: const {
          'x-api-key': 'reqres-free-v1',
        },
      );

      if (!mounted) return;

      if (resp.statusCode == 200) {
        final body = jsonDecode(resp.body) as Map<String, dynamic>;
        final data = (body['data'] ?? {}) as Map<String, dynamic>;
        setState(() {
          _user = User.fromJson(data);
          _inlineError = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Usuário carregado com sucesso')),
        );
      } else if (resp.statusCode == 404) {
        setState(() {
          _user = null;
          _inlineError = 'Usuário não encontrado!';
        });
      } else {
        setState(() {
          _user = null;
          _inlineError = 'Ocorreu um erro na comunicação. Verifique sua conexão.';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _user = null;
        _inlineError = 'Ocorreu um erro na comunicação. Verifique sua conexão.';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _limpar() {
    setState(() {
      _idCtrl.clear();
      _user = null;
      _inlineError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Busca de Usuário'),
        actions: [
          IconButton(
            tooltip: 'Limpar',
            onPressed: _loading ? null : _limpar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxWidth = constraints.maxWidth;
          final cardWidth = maxWidth < 600 ? maxWidth : 520.0;

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints.tightFor(width: cardWidth),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: _buildContent(context),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          elevation: 0,
          color: cs.primaryContainer.withValues(alpha: 0.35),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Icon(Icons.person_search_rounded, color: cs.onPrimaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Procure um usuário pelo ID (1–12)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: cs.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _idCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Digite o ID do usuário (1–12)',
                    prefixIcon: Icon(Icons.numbers),
                    hintText: 'Ex.: 7',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  enabled: !_loading,
                  onFieldSubmitted: (_) => _buscar(),
                  validator: (value) {
                    final text = (value ?? '').trim();
                    if (text.isEmpty) return 'Informe um ID.';
                    final id = int.tryParse(text);
                    if (id == null) return 'ID inválido. Digite apenas números.';
                    if (id < 1 || id > 12) return 'ID fora do intervalo (1–12).';
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                height: 56,
                child: FilledButton.icon(
                  onPressed: _loading ? null : _buscar,
                  icon: _loading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.search_rounded),
                  label: Text(_loading ? 'Buscando...' : 'Buscar'),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),
        if (_inlineError != null) ...[
          _InlineMessage(message: _inlineError!, isError: true),
          const SizedBox(height: 8),
        ],
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: _buildResultCard(context),
          ),
        ),
      ],
    );
  }

  Widget _buildResultCard(BuildContext context) {
    if (_loading) {
      return const _SkeletonCard();
    }

    if (_user != null) {
      return _UserCard(user: _user!);
    }
    return const _EmptyState();
  }
}

// -------------------- Widgets de UI reutilizáveis --------------------

class _InlineMessage extends StatelessWidget {
  final String message;
  final bool isError;
  const _InlineMessage({required this.message, this.isError = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = isError ? cs.errorContainer : cs.secondaryContainer;
    final fg = isError ? cs.onErrorContainer : cs.onSecondaryContainer;
    final icon = isError ? Icons.error_outline_rounded : Icons.info_outline_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: fg),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      key: const ValueKey('empty'),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search_rounded, size: 56, color: cs.primary),
              const SizedBox(height: 12),
              Text(
                'Digite um ID e clique em buscar.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Ex.: IDs de 1 a 12 estão disponíveis para teste.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.75),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    // Cartão base com "skeleton" simples (sem dependências externas)
    return Card(
      key: const ValueKey('skeleton'),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SkeletonBox.circle(size: 120),
            const SizedBox(height: 16),
            _SkeletonBox.rect(height: 20, width: 200),
            const SizedBox(height: 8),
            _SkeletonBox.rect(height: 14, width: 160),
          ],
        ),
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double? width;
  final double? height;
  final double? size;
  final bool isCircle;

  const _SkeletonBox.rect({this.width, this.height})
      : size = null,
        isCircle = false;
  const _SkeletonBox.circle({required this.size})
      : width = null,
        height = null,
        isCircle = true;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.35);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      width: isCircle ? size : width ?? double.infinity,
      height: isCircle ? size : height ?? 16,
      decoration: BoxDecoration(
        color: base,
        borderRadius: isCircle ? null : BorderRadius.circular(8),
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final User user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      key: const ValueKey('user'),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar com fallback de borda suave
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(user.avatar),
              onBackgroundImageError: (_, _) {},
            ),
            const SizedBox(height: 16),
            Text(
              user.fullName,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            SelectableText(
              user.email,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            // Ações (ex.: copiar email)
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: user.email));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('E-mail copiado')),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text('Copiar e-mail'),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    // Abriria um mailto: se quisermos (mantendo simples)
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('ID do usuário: ${user.id}')),
                    );
                  },
                  icon: const Icon(Icons.badge_outlined),
                  label: const Text('Detalhes'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------- Modelo --------------------

class User {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String avatar;

  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] as int,
        email: json['email'] as String,
        firstName: json['first_name'] as String,
        lastName: json['last_name'] as String,
        avatar: json['avatar'] as String,
      );

  String get fullName => '$firstName $lastName';
}
