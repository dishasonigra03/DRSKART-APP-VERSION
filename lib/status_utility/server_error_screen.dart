import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class ServerErrorScreen extends StatefulWidget {
  const ServerErrorScreen({
    super.key,
  });

  @override
  State<ServerErrorScreen> createState() =>
      _ServerErrorScreenState();
}

class _ServerErrorScreenState
    extends State<ServerErrorScreen> {
  bool _retrying = false;

  Future<void> _retry() async {
    if (_retrying) return;

    setState(() {
      _retrying = true;
    });

    await Future.delayed(
      const Duration(milliseconds: 800),
    );

    if (!mounted) return;

    setState(() {
      _retrying = false;
    });

    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(
        context,
        '/home',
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
            _ServerErrorHeader(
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
                      children: [
                        Container(
                          width: 74,
                          height: 74,
                          decoration:
                              const BoxDecoration(
                            color:
                                Color(0xFFD8F5F5),
                            shape: BoxShape.circle,
                          ),
                          alignment:
                              Alignment.center,
                          child: const Text(
                            '!',
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight:
                                  FontWeight.w700,
                              color: websiteTeal,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Something Went Wrong',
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

                        const Text(
                          'Weâ€™re experiencing some technical difficulties. Our team has been notified and is working on it.',
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            height: 1.5,
                            color:
                                websiteTextGrey,
                          ),
                        ),

                        const SizedBox(height: 28),

                        SizedBox(
                          width: double.infinity,
                          height: 43,
                          child: OutlinedButton(
                            onPressed:
                                _retrying
                                    ? null
                                    : _retry,
                            style: OutlinedButton
                                .styleFrom(
                              foregroundColor:
                                  websiteTeal,
                              side:
                                  const BorderSide(
                                color: websiteTeal,
                              ),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  7,
                                ),
                              ),
                            ),
                            child: _retrying
                                ? const SizedBox(
                                    height: 17,
                                    width: 17,
                                    child:
                                        CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color:
                                          websiteTeal,
                                    ),
                                  )
                                : const Text(
                                    'â†» Try Again',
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

class _ServerErrorHeader extends StatelessWidget {
  final VoidCallback onBack;

  const _ServerErrorHeader({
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
            Image.asset(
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
                    fontWeight:
                        FontWeight.w500,
                    color: websiteTeal,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
