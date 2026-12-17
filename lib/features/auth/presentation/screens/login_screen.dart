import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/app_config.dart';
import '../providers/auth_provider.dart';
import '../widgets/pin_pad_widget.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(
    text: AppConfig.isDemoMode ? 'coursier@medroute.fr' : '',
  );
  final _passwordController = TextEditingController(
    text: AppConfig.isDemoMode ? 'MedRoute2026!' : '',
  );

  bool _usePinMode = false;
  bool _obscurePassword = true;
  String _pinInput = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final remembered = ref.read(authStateProvider).rememberedCourierForPin;
      if (remembered != null && remembered.hasPinConfigured) {
        setState(() => _usePinMode = true);
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitCredentials() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(authStateProvider.notifier).loginWithCredentials(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  Future<void> _onPinDigit(String digit) async {
    if (_pinInput.length >= 4) return;
    setState(() => _pinInput += digit);

    if (_pinInput.length == 4) {
      final pinToVerify = _pinInput;
      final ok = await ref.read(authStateProvider.notifier).loginWithPin(pinToVerify);
      if (!mounted) return;
      if (!ok) {
        setState(() => _pinInput = '');
      }
    }
  }

  void _onPinBackspace() {
    if (_pinInput.isEmpty) return;
    setState(() => _pinInput = _pinInput.substring(0, _pinInput.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final remembered = authState.rememberedCourierForPin;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.local_shipping_rounded, size: 64, color: colorScheme.primary),
                  const SizedBox(height: 12),
                  const Text(
                    'MedRoute Coursier',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Traçabilité des prélèvements biologiques',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),

                  // Sélecteur Mode Identifiants vs Mode PIN Rapide (Section 2.A.1)
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment<bool>(
                        value: false,
                        icon: Icon(Icons.badge_outlined),
                        label: Text('Identifiants'),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        icon: Icon(Icons.dialpad),
                        label: Text('Code PIN Rapide'),
                      ),
                    ],
                    selected: {_usePinMode},
                    onSelectionChanged: (selection) {
                      setState(() {
                        _usePinMode = selection.first;
                        _pinInput = '';
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  if (authState.errorMessage != null) ...[
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.error, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.gpp_bad_rounded, color: colorScheme.error, size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              authState.errorMessage!,
                              style: TextStyle(
                                color: colorScheme.onErrorContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: _usePinMode
                          ? _buildPinCard(remembered?.fullName, authState.isLoading)
                          : _buildCredentialsForm(authState.isLoading),
                    ),
                  ),

                  if (AppConfig.isDemoMode) ...[
                    const SizedBox(height: 16),
                    _buildDemoHelperCard(),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPinCard(String? courierName, bool isLoading) {
    return Column(
      children: [
        Text(
          courierName != null ? 'Bonjour, $courierName' : 'Déverrouillage rapide par PIN',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          courierName != null
              ? 'Saisissez votre code PIN à 4 chiffres'
              : 'Connectez-vous une première fois via l’onglet Identifiants pour lier votre appareil.',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 20),
        PinPadWidget(
          currentPin: _pinInput,
          isLoading: isLoading,
          onDigitPressed: _onPinDigit,
          onBackspacePressed: _onPinBackspace,
        ),
      ],
    );
  }

  Widget _buildCredentialsForm(bool isLoading) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email professionnel',
              prefixIcon: Icon(Icons.email_outlined),
            ),
            validator: (value) =>
                (value == null || !value.contains('@')) ? 'Adresse email valide requise' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: 'Mot de passe',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            validator: (value) =>
                (value == null || value.length < 6) ? 'Mot de passe requis (min. 6 caractères)' : null,
          ),
          const SizedBox(height: 22),
          ElevatedButton.icon(
            onPressed: isLoading ? null : _submitCredentials,
            icon: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                  )
                : const Icon(Icons.login, size: 26),
            label: Text(isLoading ? 'Vérification des habilitations...' : 'Se connecter'),
          ),
        ],
      ),
    );
  }

  Widget _buildDemoHelperCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blueGrey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.withValues(alpha: 0.3)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mode Démonstration Actif (Comptes de test) :',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          ),
          SizedBox(height: 4),
          Text('• Coursier actif : coursier@medroute.fr / MedRoute2026! (PIN: 2580)', style: TextStyle(fontSize: 12)),
          Text('• Compte révoqué : suspendu@medroute.fr / MedRoute2026!', style: TextStyle(fontSize: 12)),
          Text('• Rôle non-coursier : admin@medroute.fr / MedRoute2026!', style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
