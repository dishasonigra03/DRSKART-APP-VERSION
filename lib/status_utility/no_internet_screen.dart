import 'dart:io';

import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class NoInternetScreen extends StatefulWidget {
  const NoInternetScreen({
    super.key,
  });

  @override
  State<NoInternetScreen> createState() =>
      _NoInternetScreenState();
}

class _NoInternetScreenState
    extends State<NoInternetScreen> {
  bool _checking = false;
  String _message =
      'Looks like youâ€™re offline. Please check your connection and try again.';

  Future<bool> _hasInternetConnection() async {
    try {
      final result =
          await InternetAddress.lookup('example.com');

      return result.isNotEmpty &&
          result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }

  Future<void> _retry() async {
    if (_checking) return;

    setState(() {
      _checking = true;
      _message = 'Checking your internet connection...';
    });

    final connected =
        await _hasInternetConnection();

    if (!mounted) return;

    if (connected) {
      setState(() {
        _checking = false;
        _message = 'Connection restored.';
      });

      await Future.delayed(
        const Duration(milliseconds: 500),
      );

      if (!mounted) return;

      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      } else {
        Navigator.pushReplacementNamed(
          context,
          '/home',
        );
      }
    } else {
      setState(() {
        _checking = false;
        _message =
            'Looks like youâ€™re offline. Please check your connection and try again.';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No internet connection found.',
          ),
        ),
      );
    }
  }

  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(
        context,
        '/home',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      body: SafeArea(
        child: Column(
          children: [
            _ErrorPageHeader(
              onBack: _goBack,
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 40,
                  ),
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(
                      maxWidth: 430,
                    ),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        _ErrorIcon(
                          icon: Icons
                              .wifi_off_rounded,
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'No Internet Connection',
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight:
                                FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),

                        const SizedBox(height: 8),

                        AnimatedSwitcher(
                          duration:
                              const Duration(
                            milliseconds: 200,
                          ),
                          child: Text(
                            _message,
                            key: ValueKey(
                              _message,
                            ),
                            textAlign:
                                TextAlign.center,
                            style: const TextStyle(
                              fontSize: 10,
                              height: 1.5,
                              color:
                                  websiteTextGrey,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        SizedBox(
                          width: double.infinity,
                          height: 43,
                          child: ElevatedButton(
                            onPressed:
                                _checking
                                    ? null
                                    : _retry,
                            style: ElevatedButton
                                .styleFrom(
                              backgroundColor:
                                  websiteTeal,
                              disabledBackgroundColor:
                                  websiteTeal
                                      .withValues(
                                alpha: 0.55,
                              ),
                              foregroundColor:
                                  Colors.white,
                              elevation: 0,
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  7,
                                ),
                              ),
                            ),
                            child: _checking
                                ? const SizedBox(
                                    height: 17,
                                    width: 17,
                                    child:
                                        CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color:
                                          Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'â†» Retry',
                                    style:
                                        TextStyle(
                                      fontSize: 11,
                                      fontWeight:
                                          FontWeight
                                              .w600,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorPageHeader extends StatelessWidget {
  final VoidCallback onBack;

  const _ErrorPageHeader({
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 68,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: onBack,
              padding: EdgeInsets.zero,
              constraints:
                  const BoxConstraints(),
              icon: const Icon(
                Icons.arrow_back,
                color: websiteNavy,
                size: 25,
              ),
            ),
            const SizedBox(width: 25),
            const _DrsKartLogo(),
          ],
        ),
      ),
    );
  }
}

class _DrsKartLogo extends StatelessWidget {
  const _DrsKartLogo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/drskart_logo.jpg',
      width: 104,
      height: 40,
      fit: BoxFit.contain,
      errorBuilder:
          (context, error, stackTrace) {
        return const Text(
          'DrsKart',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w500,
            color: websiteTeal,
          ),
        );
      },
    );
  }
}

class _ErrorIcon extends StatelessWidget {
  final IconData icon;

  const _ErrorIcon({
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      height: 74,
      decoration: const BoxDecoration(
        color: Color(0xFFD8F5F5),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 31,
        color: websiteTeal,
      ),
    );
  }
}
