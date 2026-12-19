// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:safar_client/safar_client.dart';

import '../services/safar_backend_client.dart';

enum _LoadState { idle, loading, success, error }

/// Initial SAFAR home screen verifying live Serverpod & PostgreSQL connectivity.
class SafarHomeScreen extends StatefulWidget {
  final SafarBackendGateway backend;
  final bool autoCheckOnLoad;

  const SafarHomeScreen({
    super.key,
    required this.backend,
    this.autoCheckOnLoad = true,
  });

  @override
  State<SafarHomeScreen> createState() => _SafarHomeScreenState();
}

class _SafarHomeScreenState extends State<SafarHomeScreen> {
  _LoadState _healthState = _LoadState.idle;
  BackendHealth? _health;
  String? _healthError;

  _LoadState _greetingState = _LoadState.idle;
  String? _greetingMessage;
  String? _greetingError;
  final TextEditingController _nameController = TextEditingController(
    text: 'Student',
  );

  @override
  void initState() {
    super.initState();
    if (widget.autoCheckOnLoad) {
      _runHealthCheck();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _runHealthCheck() async {
    setState(() {
      _healthState = _LoadState.loading;
      _healthError = null;
    });

    try {
      final result = await widget.backend.checkHealth();
      if (!mounted) return;
      setState(() {
        _health = result;
        _healthState = _LoadState.success;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _health = null;
        _healthError = error.toString();
        _healthState = _LoadState.error;
      });
    }
  }

  Future<void> _sendGreeting() async {
    final trimmed = _nameController.text.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _greetingState = _LoadState.error;
        _greetingMessage = null;
        _greetingError = 'Please enter a name to test the endpoint.';
      });
      return;
    }

    setState(() {
      _greetingState = _LoadState.loading;
      _greetingError = null;
    });

    try {
      final result = await widget.backend.sayHello(trimmed);
      if (!mounted) return;
      setState(() {
        _greetingMessage = result.message;
        _greetingState = _LoadState.success;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _greetingMessage = null;
        _greetingError = error.toString();
        _greetingState = _LoadState.error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final config = widget.backend.config;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.directions_car_filled_rounded, color: colors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    config.appName,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                  Text(
                    config.tagline,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(
              label: Text(config.environment.name.toUpperCase()),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _EnvironmentBanner(
                environment: config.environment.name,
                serverUrl: config.serverUrl,
              ),
              const SizedBox(height: 16),
              _HealthCard(
                state: _healthState,
                health: _health,
                errorMessage: _healthError,
                onCheck: _runHealthCheck,
              ),
              const SizedBox(height: 16),
              _GreetingTestCard(
                controller: _nameController,
                state: _greetingState,
                resultMessage: _greetingMessage,
                errorMessage: _greetingError,
                onSend: _sendGreeting,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EnvironmentBanner extends StatelessWidget {
  final String environment;
  final String serverUrl;

  const _EnvironmentBanner({
    required this.environment,
    required this.serverUrl,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.dns_outlined, color: colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Serverpod Connection Target',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$serverUrl  •  env: $environment',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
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

class _HealthCard extends StatelessWidget {
  final _LoadState state;
  final BackendHealth? health;
  final String? errorMessage;
  final VoidCallback onCheck;

  const _HealthCard({
    required this.state,
    required this.health,
    required this.errorMessage,
    required this.onCheck,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.monitor_heart_outlined, color: colors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Backend & PostgreSQL Health',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                FilledButton.icon(
                  onPressed: state == _LoadState.loading ? null : onCheck,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('Check Health'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (state == _LoadState.loading)
              const Row(
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Checking Serverpod & PostgreSQL connection...',
                    ),
                  ),
                ],
              )
            else if (state == _LoadState.error)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colors.errorContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Connection Failed',
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.onErrorContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      errorMessage ?? 'Unknown backend error.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onErrorContainer,
                      ),
                    ),
                  ],
                ),
              )
            else if (state == _LoadState.success && health != null)
              _HealthSuccessBody(health: health!)
            else
              Text(
                'No health check has run yet. Tap "Check Health" to test backend connectivity.',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HealthSuccessBody extends StatelessWidget {
  final BackendHealth health;

  const _HealthSuccessBody({required this.health});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isHealthy = health.status == 'ok' && health.databaseConnected;

    final containerColor = isHealthy
        ? colors.primaryContainer
        : colors.tertiaryContainer;
    final contentColor = isHealthy
        ? colors.onPrimaryContainer
        : colors.onTertiaryContainer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isHealthy ? Icons.check_circle : Icons.warning_amber_rounded,
                color: contentColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Status: ${health.status.toUpperCase()}',
                  style: textTheme.titleSmall?.copyWith(
                    color: contentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            health.message,
            style: textTheme.bodyMedium?.copyWith(color: contentColor),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatusTag(
                label:
                    'PostgreSQL: ${health.databaseConnected ? 'Connected' : 'Disconnected'}',
                color: contentColor,
              ),
              if (health.databaseLatencyMs != null)
                _StatusTag(
                  label: 'DB Latency: ${health.databaseLatencyMs} ms',
                  color: contentColor,
                ),
              _StatusTag(
                label: 'Mode: ${health.environment}',
                color: contentColor,
              ),
              _StatusTag(
                label: 'v${health.version}',
                color: contentColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusTag extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
      ),
    );
  }
}

class _GreetingTestCard extends StatelessWidget {
  final TextEditingController controller;
  final _LoadState state;
  final String? resultMessage;
  final String? errorMessage;
  final VoidCallback onSend;

  const _GreetingTestCard({
    required this.controller,
    required this.state,
    required this.resultMessage,
    required this.errorMessage,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick RPC Verification (Greeting Endpoint)',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    onSubmitted: (_) => onSend(),
                    decoration: const InputDecoration(
                      labelText: 'Your name',
                      hintText: 'Enter a student name',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: state == _LoadState.loading ? null : onSend,
                  child: state == _LoadState.loading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Send'),
                ),
              ],
            ),
            if (state == _LoadState.success && resultMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                'Response: $resultMessage',
                style: textTheme.bodyMedium?.copyWith(color: colors.primary),
              ),
            ] else if (state == _LoadState.error && errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                errorMessage!,
                style: textTheme.bodyMedium?.copyWith(color: colors.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
