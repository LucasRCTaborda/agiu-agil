import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/mock/mock_auth.dart';
import '../../../core/services/google_auth_service.dart';

/// Frame 12 — Tela de Login do Agiu Ágil
/// Tema escuro, inspirado no design system do aplicativo.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.onLoginSuccess,
  });

  final VoidCallback? onLoginSuccess;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  // ── Controllers ──────────────────────────────
  final _formKey          = GlobalKey<FormState>();
  final _emailController  = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus    = FocusNode();
  final _passwordFocus = FocusNode();

  // ── State ─────────────────────────────────────
  bool _obscurePassword = true;
  bool _isLoading       = false;
  bool _rememberMe      = false;

  // ── Animações ─────────────────────────────────
  late AnimationController _animCtrl;
  late Animation<double>    _fadeAnim;
  late Animation<Offset>    _slideAnim;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor:          Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
    _animCtrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end:   Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic));
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  // ── Actions ───────────────────────────────────
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    try {
      // Usar MockAuthService para testes
      final result = await MockAuthService.login(
        _emailController.text,
        _passwordController.text,
      );

      if (!mounted) return;

      if (result.success) {
        // Sucesso — mostrar SnackBar e "navegar" (comentado para teste)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Bem-vindo, ${result.user?.name}! 🎉',
              style: const TextStyle(
                fontFamily:  'Inter',
                fontWeight:  FontWeight.w600,
                color:       Colors.white,
              ),
            ),
            backgroundColor: AppColors.accentGreen,
            behavior:        SnackBarBehavior.floating,
          ),
        );
        // Chamad o callback de sucesso
        Future.delayed(const Duration(milliseconds: 500), () {
          widget.onLoginSuccess?.call();
        });
        print('Login bem-sucedido: ${result.user?.email}');
        print('Token: ${result.token}');
      } else {
        // Erro — mostrar SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.error ?? 'Erro ao fazer login',
              style: const TextStyle(
                fontFamily:  'Inter',
                fontWeight:  FontWeight.w600,
                color:       Colors.white,
              ),
            ),
            backgroundColor: AppColors.priorityHigh,
            behavior:        SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro: ${e.toString()}'),
          backgroundColor: AppColors.priorityHigh,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Fazer login com Google
  Future<void> _handleGoogleSignIn() async {
    setState(() => _isLoading = true);

    try {
      final result = await GoogleAuthService.signInWithGoogle();

      if (!mounted) return;

      if (result.success && result.user != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Bem-vindo, ${result.user!.displayName}! 🎉',
              style: const TextStyle(
                fontFamily:  'Inter',
                fontWeight:  FontWeight.w600,
                color:       Colors.white,
              ),
            ),
            backgroundColor: AppColors.accentGreen,
            behavior:        SnackBarBehavior.floating,
          ),
        );
        print('Google Login bem-sucedido:');
        print('  Email: ${result.user!.email}');
        print('  ID Token: ${result.idToken}');
        print('  Access Token: ${result.accessToken}');
        // Chamar callback de sucesso
        Future.delayed(const Duration(milliseconds: 500), () {
          widget.onLoginSuccess?.call();
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.error ?? 'Erro ao fazer login com Google',
              style: const TextStyle(
                fontFamily:  'Inter',
                fontWeight:  FontWeight.w600,
                color:       Colors.white,
              ),
            ),
            backgroundColor: AppColors.priorityHigh,
            behavior:        SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro: ${e.toString()}'),
          backgroundColor: AppColors.priorityHigh,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ── Build ─────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: SlideTransition(
            position: _slideAnim,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 48),

                    // ── Logo + Branding ──────────
                    _buildBranding(),

                    const SizedBox(height: 48),

                    // ── Título ───────────────────
                    _buildHeader(),

                    const SizedBox(height: 36),

                    // ── Campo E-mail ─────────────
                    _buildEmailField(),

                    const SizedBox(height: 16),

                    // ── Campo Senha ──────────────
                    _buildPasswordField(),

                    const SizedBox(height: 12),

                    // ── Lembrar + Esqueci ────────
                    _buildOptionsRow(),

                    const SizedBox(height: 36),

                    // ── Botão Entrar ─────────────
                    _buildLoginButton(),

                    const SizedBox(height: 24),

                    // ── Divisor Social ───────────
                    _buildDivider(),

                    const SizedBox(height: 24),

                    // ── SSO / OAuth ──────────────
                    _buildSSORow(),

                    const SizedBox(height: 40),

                    // ── Rodapé ───────────────────
                    _buildFooter(),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Widgets ───────────────────────────────────

  Widget _buildBranding() {
    return Row(
      children: [
        // Ícone com gradiente
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            gradient: AppColors.blueGradient,
            borderRadius: BorderRadius.circular(14),
            boxShadow: AppColors.glowBlue,
          ),
          child: const Center(
            child: Icon(Icons.bolt_rounded, color: Colors.white, size: 28),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'AGIU ',
                    style: TextStyle(
                      fontFamily:    'Inter',
                      fontSize:      20,
                      fontWeight:    FontWeight.w800,
                      color:         AppColors.textPrimaryDark,
                      letterSpacing: 2,
                    ),
                  ),
                  TextSpan(
                    text: 'ÁGIL',
                    style: TextStyle(
                      fontFamily:    'Inter',
                      fontSize:      20,
                      fontWeight:    FontWeight.w800,
                      color:         AppColors.primaryBlue,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            const Text(
              'Gestão Ágil Educacional',
              style: TextStyle(
                fontFamily:    'Inter',
                fontSize:      11,
                fontWeight:    FontWeight.w500,
                color:         AppColors.textTertiaryDark,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bem-vindo de\nvolta! 👋',
          style: TextStyle(
            fontFamily:  'Inter',
            fontSize:    32,
            fontWeight:  FontWeight.w800,
            color:       AppColors.textPrimaryDark,
            height:      1.2,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Acesse sua conta para gerenciar\nseus projetos e tarefas.',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize:   15,
            fontWeight: FontWeight.w400,
            color:      AppColors.textSecondaryDark,
            height:     1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel(label: 'E-MAIL'),
        const SizedBox(height: 8),
        TextFormField(
          controller:   _emailController,
          focusNode:    _emailFocus,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autocorrect:  false,
          style: const TextStyle(
            fontFamily: 'Inter',
            color:      AppColors.textPrimaryDark,
            fontSize:   15,
          ),
          decoration: const InputDecoration(
            hintText: 'seu@email.com',
            prefixIcon: Icon(Icons.alternate_email_rounded, size: 20),
          ),
          onFieldSubmitted: (_) =>
              FocusScope.of(context).requestFocus(_passwordFocus),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Informe seu e-mail';
            }
            final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
            if (!emailRegex.hasMatch(value.trim())) {
              return 'E-mail inválido';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel(label: 'SENHA'),
        const SizedBox(height: 8),
        TextFormField(
          controller:       _passwordController,
          focusNode:        _passwordFocus,
          obscureText:      _obscurePassword,
          textInputAction:  TextInputAction.done,
          style: const TextStyle(
            fontFamily: 'Inter',
            color:      AppColors.textPrimaryDark,
            fontSize:   15,
          ),
          decoration: InputDecoration(
            hintText:  '••••••••',
            prefixIcon: const Icon(Icons.lock_outline_rounded, size: 20),
            suffixIcon: IconButton(
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20,
                color: AppColors.textTertiaryDark,
              ),
            ),
          ),
          onFieldSubmitted: (_) => _handleLogin(),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Informe sua senha';
            }
            if (value.length < 6) {
              return 'Senha deve ter pelo menos 6 caracteres';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildOptionsRow() {
    return Row(
      children: [
        // Checkbox Lembrar-me
        GestureDetector(
          onTap: () => setState(() => _rememberMe = !_rememberMe),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: _rememberMe
                      ? AppColors.primaryBlue
                      : Colors.transparent,
                  border: Border.all(
                    color: _rememberMe
                        ? AppColors.primaryBlue
                        : AppColors.darkBorder,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: _rememberMe
                    ? const Icon(Icons.check_rounded,
                        color: Colors.white, size: 14)
                    : null,
              ),
              const SizedBox(width: 8),
              const Text(
                'Lembrar-me',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize:   13,
                  color:      AppColors.textSecondaryDark,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        // Esqueci a senha
        TextButton(
          onPressed: () {
            // TODO: navegar para tela de recuperação de senha
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'Esqueci a senha',
            style: TextStyle(
              fontFamily:  'Inter',
              fontSize:    13,
              fontWeight:  FontWeight.w600,
              color:       AppColors.primaryBlue,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primaryBlueDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Entrar',
                      style: TextStyle(
                        fontFamily:  'Inter',
                        fontSize:    16,
                        fontWeight:  FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: AppColors.darkBorder, thickness: 1),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'ou continue com',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize:   12,
              color:      AppColors.textTertiaryDark,
            ),
          ),
        ),
        const Expanded(
          child: Divider(color: AppColors.darkBorder, thickness: 1),
        ),
      ],
    );
  }

  Widget _buildSSORow() {
    return _SocialButton(
      label:    'Google',
      iconData: Icons.g_mobiledata_rounded,
      iconColor: const Color(0xFFEA4335),
      onTap: () => _handleGoogleSignIn(),
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Não tem uma conta? ',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize:   14,
              color:      AppColors.textSecondaryDark,
            ),
          ),
          GestureDetector(
            onTap: () {
              // TODO: navegar para tela de cadastro
            },
            child: const Text(
              'Cadastre-se',
              style: TextStyle(
                fontFamily:  'Inter',
                fontSize:    14,
                fontWeight:  FontWeight.w700,
                color:       AppColors.primaryBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Widgets Auxiliares
// ─────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontFamily:    'Inter',
        fontSize:      11,
        fontWeight:    FontWeight.w700,
        color:         AppColors.textTertiaryDark,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.iconData,
    required this.iconColor,
    required this.onTap,
  });
  final String   label;
  final IconData iconData;
  final Color    iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: AppColors.darkCardElevated,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.darkBorder, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, color: iconColor, size: 24),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontFamily:  'Inter',
                fontSize:    13,
                fontWeight:  FontWeight.w600,
                color:       AppColors.textPrimaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
