// ignore_for_file: unused_element

import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({
    super.key,
  });

  @override
  State<MaintenanceScreen> createState() =>
      _MaintenanceScreenState();
}

class _MaintenanceScreenState
    extends State<MaintenanceScreen> {
  bool _retrying = false;

  Future<void> _tryAgainLater() async {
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
            const _MaintenanceHeader(
              iconColor: websiteNavy,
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
                            'âš™',
                            style: TextStyle(
                              fontSize: 34,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Weâ€™re Under Maintenance',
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
                          'Weâ€™re working hard to improve your experience. Please check back in a while.',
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
                                    : _tryAgainLater,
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
                                    width: 17,
                                    height: 17,
                                    child:
                                        CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color:
                                          websiteTeal,
                                    ),
                                  )
                                : const Text(
                                    'â—· Try Again Later',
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

class _MaintenanceHeader extends StatelessWidget {
  final Color iconColor;

  const _MaintenanceHeader({
    required this.iconColor,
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
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushReplacementNamed(
                    context,
                    '/home',
                  );
                }
              },
              padding: EdgeInsets.zero,
              constraints:
                  const BoxConstraints(),
              icon: Icon(
                Icons.arrow_back,
                color: iconColor,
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
