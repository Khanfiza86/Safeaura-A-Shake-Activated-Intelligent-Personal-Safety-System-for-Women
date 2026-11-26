// lib/screens/alerts/alerts_screen.dart

// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../services/app_provider.dart';
import '../../models/alert_model.dart';
import '../../routes/app_router.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  int _selectedFilter = 0;

  final List<String> _filters = [
    'All',
    'SOS',
    'Safe Walk',
    'Location',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    final alertsP = context.watch<AlertsProvider>();

    final allAlerts = List<AlertModel>.from(
      alertsP.alerts,
    );

    final filteredAlerts = _filterAlerts(allAlerts);

    final today = <AlertModel>[];
    final yesterday = <AlertModel>[];
    final earlier = <AlertModel>[];

    final now = DateTime.now();

    for (final alert in filteredAlerts) {
      if (_isSameDay(alert.triggeredAt, now)) {
        today.add(alert);
      } else if (_isSameDay(
        alert.triggeredAt,
        now.subtract(
          const Duration(days: 1),
        ),
      )) {
        yesterday.add(alert);
      } else {
        earlier.add(alert);
      }
    }

    // Newest alerts first
    today.sort(
      (a, b) => b.triggeredAt.compareTo(
        a.triggeredAt,
      ),
    );

    yesterday.sort(
      (a, b) => b.triggeredAt.compareTo(
        a.triggeredAt,
      ),
    );

    earlier.sort(
      (a, b) => b.triggeredAt.compareTo(
        a.triggeredAt,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FF),

      // ======================================================
      // COMPLETE PAGE SCROLLS TOGETHER
      // ======================================================

      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),

        slivers: [
          // ==================================================
          // HEADER
          // ==================================================

          SliverToBoxAdapter(
            child: _buildHeader(context),
          ),

          // ==================================================
          // FILTER TABS
          // ==================================================

          SliverToBoxAdapter(
            child: _buildFilterTabs(),
          ),

          // ==================================================
          // ALERT CONTENT
          // ==================================================

          if (filteredAlerts.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _buildEmptyState(),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                16,
                2,
                16,
                110,
              ),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    // ==================================================
                    // TODAY
                    // ==================================================

                    if (today.isNotEmpty) ...[
                      _buildSectionTitle('Today'),

                      const SizedBox(
                        height: 8,
                      ),

                      ...today.map(
                        (alert) => Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 11,
                          ),
                          child: _AlertCard(
                            alert: alert,
                          ),
                        ),
                      ),
                    ],

                    // ==================================================
                    // YESTERDAY
                    // ==================================================

                    if (yesterday.isNotEmpty) ...[
                      _buildSectionTitle(
                        'Yesterday',
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      ...yesterday.map(
                        (alert) => Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 11,
                          ),
                          child: _AlertCard(
                            alert: alert,
                          ),
                        ),
                      ),
                    ],

                    // ==================================================
                    // EARLIER
                    // ==================================================

                    if (earlier.isNotEmpty) ...[
                      _buildSectionTitle(
                        'Earlier',
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      ...earlier.map(
                        (alert) => Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 11,
                          ),
                          child: _AlertCard(
                            alert: alert,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ==========================================================
  // HEADER
  // BACK BUTTON REMOVED
  // COMPACT HEADER
  // ==========================================================

  Widget _buildHeader(BuildContext context) {
    return ClipPath(
      clipper: _HeaderWaveClipper(),

      child: Container(
        // Reduced header height
        height: 135,

        // Reduced top padding
        padding: const EdgeInsets.fromLTRB(
          24,
          35,
          24,
          0,
        ),

        // Purple color
        decoration: const BoxDecoration(
          color: Color(0xFF49378F),
        ),

        // ====================================================
        // NO BACK BUTTON
        // TITLE DIRECTLY ON LEFT
        // ====================================================

        child: const Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // ==================================================
            // TITLE
            // ==================================================

            Text(
              'Alerts',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),

            SizedBox(
              height: 5,
            ),

            // ==================================================
            // SUBTITLE
            // ==================================================

            Text(
              'Stay informed. Stay safe.',
              style: TextStyle(
                fontSize: 12.5,
                color: Colors.white70,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // FILTER TABS
  // ==========================================================

  Widget _buildFilterTabs() {
    return SizedBox(
      height: 62,

      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          16,
          9,
          16,
          9,
        ),

        scrollDirection:
            Axis.horizontal,

        physics:
            const BouncingScrollPhysics(),

        itemCount:
            _filters.length,

        separatorBuilder: (_, __) =>
            const SizedBox(
          width: 8,
        ),

        itemBuilder: (context, index) {
          final selected =
              _selectedFilter == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedFilter = index;
              });
            },

            child: AnimatedContainer(
              duration:
                  const Duration(
                milliseconds: 180,
              ),

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 21,
              ),

              decoration:
                  BoxDecoration(
                color: selected
                    ? const Color(
                        0xFF5B43D6,
                      )
                    : const Color(
                        0xFFF0EEFB,
                      ),

                borderRadius:
                    BorderRadius.circular(
                  24,
                ),
              ),

              alignment:
                  Alignment.center,

              child: Text(
                _filters[index],

                style: TextStyle(
                  fontSize: 13.5,

                  fontWeight: selected
                      ? FontWeight.w600
                      : FontWeight.w500,

                  color: selected
                      ? Colors.white
                      : const Color(
                          0xFF11194F,
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================================
  // SECTION TITLE
  // ==========================================================

  Widget _buildSectionTitle(
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 6,
        top: 2,
      ),

      child: Text(
        title,

        style: const TextStyle(
          fontSize: 22,
          fontWeight:
              FontWeight.w800,
          color: Color(
            0xFF11194F,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // FILTER LOGIC
  // ==========================================================

  List<AlertModel> _filterAlerts(
    List<AlertModel> alerts,
  ) {
    switch (_selectedFilter) {
      // ------------------------------------------------------
      // SOS
      // ------------------------------------------------------

      case 1:
        return alerts
            .where(
              (alert) =>
                  alert.type ==
                  AlertType.sos,
            )
            .toList();

      // ------------------------------------------------------
      // SAFE WALK
      // ------------------------------------------------------

      case 2:
        return alerts
            .where(
              (alert) =>
                  alert.type ==
                  AlertType.safe_walk,
            )
            .toList();

      // ------------------------------------------------------
      // LOCATION
      // ------------------------------------------------------

      case 3:
        return alerts
            .where(
              (alert) =>
                  alert.note
                      ?.toLowerCase()
                      .contains(
                        'location',
                      ) ==
                  true ||
                  alert.note
                      ?.toLowerCase()
                      .contains(
                        'shared',
                      ) ==
                  true,
            )
            .toList();

      // ------------------------------------------------------
      // OTHER
      // ------------------------------------------------------

      case 4:
        return alerts
            .where(
              (alert) =>
                  alert.type ==
                      AlertType.fake_call ||
                  alert.type ==
                      AlertType.check_in,
            )
            .toList();

      // ------------------------------------------------------
      // ALL
      // ------------------------------------------------------

      default:
        return alerts;
    }
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.only(
          bottom: 80,
        ),

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            Container(
              width: 75,
              height: 75,

              decoration:
                  const BoxDecoration(
                color: Color(
                  0xFFEDE9FF,
                ),

                shape:
                    BoxShape.circle,
              ),

              child: const Icon(
                Icons
                    .notifications_none_rounded,
                size: 35,
                color:
                    Color(
                  0xFF57489E,
                ),
              ),
            ),

            const SizedBox(
              height: 14,
            ),

            const Text(
              'No alerts found',

              style: TextStyle(
                fontSize: 16,
                fontWeight:
                    FontWeight.w700,
                color:
                    Color(
                  0xFF11194F,
                ),
              ),
            ),

            const SizedBox(
              height: 5,
            ),

            const Text(
              'You’re all clear! No alerts in this category.',

              textAlign:
                  TextAlign.center,

              style: TextStyle(
                fontSize: 11.5,
                color:
                    Color(
                  0xFF8889A4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // SAME DAY
  // ==========================================================

  bool _isSameDay(
    DateTime first,
    DateTime second,
  ) {
    return first.year ==
            second.year &&
        first.month ==
            second.month &&
        first.day ==
            second.day;
  }
}

// ============================================================
// ALERT CARD
// ============================================================

class _AlertCard extends StatelessWidget {
  final AlertModel alert;

  const _AlertCard({
    required this.alert,
  });

  // ==========================================================
  // TYPE COLOR
  // ==========================================================

  Color get _typeColor {
    switch (alert.type) {
      case AlertType.sos:
        return const Color(
          0xFFFF4B52,
        );

      case AlertType.safe_walk:
        return const Color(
          0xFF12A96B,
        );

      case AlertType.fake_call:
        return const Color(
          0xFF6945D8,
        );

      case AlertType.check_in:
        return const Color(
          0xFF1877E8,
        );
    }
  }

  // ==========================================================
  // TYPE BACKGROUND
  // ==========================================================

  Color get _typeBackground {
    switch (alert.type) {
      case AlertType.sos:
        return const Color(
          0xFFFFE4E5,
        );

      case AlertType.safe_walk:
        return const Color(
          0xFFE2F7ED,
        );

      case AlertType.fake_call:
        return const Color(
          0xFFECE7FF,
        );

      case AlertType.check_in:
        return const Color(
          0xFFE5F0FF,
        );
    }
  }

  // ==========================================================
  // ICON
  // ==========================================================

  IconData get _typeIcon {
    switch (alert.type) {
      case AlertType.sos:
        return Icons
            .notifications_active_rounded;

      case AlertType.safe_walk:
        return Icons
            .directions_walk_rounded;

      case AlertType.fake_call:
        return Icons
            .phone_in_talk_rounded;

      case AlertType.check_in:
        return Icons
            .check_circle_outline_rounded;
    }
  }

  // ==========================================================
  // STATUS COLOR
  // ==========================================================

  Color get _statusColor {
    switch (alert.status) {
      case AlertStatus.active:
        return const Color(
          0xFF6744D9,
        );

      case AlertStatus.resolved:
        return const Color(
          0xFF0CA768,
        );

      case AlertStatus.dismissed:
        return const Color(
          0xFF888A9C,
        );
    }
  }

  // ==========================================================
  // STATUS BACKGROUND
  // ==========================================================

  Color get _statusBackground {
    switch (alert.status) {
      case AlertStatus.active:
        return const Color(
          0xFFF0EAFF,
        );

      case AlertStatus.resolved:
        return const Color(
          0xFFE2F7EC,
        );

      case AlertStatus.dismissed:
        return const Color(
          0xFFF1F1F4,
        );
    }
  }

  // ==========================================================
  // STATUS LABEL
  // ==========================================================

  String get _statusLabel {
    switch (alert.status) {
      case AlertStatus.active:
        return 'Active';

      case AlertStatus.resolved:
        return 'Completed';

      case AlertStatus.dismissed:
        return 'Dismissed';
    }
  }

  // ==========================================================
  // DESCRIPTION
  // ==========================================================

  String get _description {
    if (alert.note != null &&
        alert.note!.trim().isNotEmpty) {
      return alert.note!;
    }

    switch (alert.type) {
      case AlertType.sos:
        return 'Emergency alert sent to your trusted contacts.';

      case AlertType.safe_walk:
        return 'Your safe walk journey has been started.';

      case AlertType.fake_call:
        return 'Fake call was activated for your safety.';

      case AlertType.check_in:
        return 'Check-in completed successfully.';
    }
  }

  // ==========================================================
  // TIME
  // ==========================================================

  String _formattedTime() {
    final now = DateTime.now();
    final date = alert.triggeredAt;

    final time = DateFormat(
      'hh:mm a',
    ).format(date);

    if (_isSameDay(
      date,
      now,
    )) {
      return 'Today, $time';
    }

    if (_isSameDay(
      date,
      now.subtract(
        const Duration(
          days: 1,
        ),
      ),
    )) {
      return 'Yesterday, $time';
    }

    return DateFormat(
      'd MMM yyyy, hh:mm a',
    ).format(date);
  }

  // ==========================================================
  // SAME DAY
  // ==========================================================

  bool _isSameDay(
    DateTime first,
    DateTime second,
  ) {
    return first.year ==
            second.year &&
        first.month ==
            second.month &&
        first.day ==
            second.day;
  }

  // ==========================================================
  // ALERT CARD
  // ==========================================================

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      decoration:
          BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          19,
        ),

        border: Border.all(
          color:
              _typeColor.withOpacity(
            0.09,
          ),
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
              0.03,
            ),
            blurRadius: 8,
            offset:
                const Offset(
              0,
              3,
            ),
          ),
        ],
      ),

      child: Padding(
        padding:
            const EdgeInsets.fromLTRB(
          14,
          12,
          12,
          11,
        ),

        child: Column(
          children: [
            // ==================================================
            // TOP ROW
            // ICON + TITLE + DESCRIPTION + STATUS
            // ==================================================

            Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                // ------------------------------------------------
                // ICON
                // ------------------------------------------------

                Container(
                  width: 50,
                  height: 50,

                  decoration:
                      BoxDecoration(
                    color:
                        _typeBackground,
                    shape:
                        BoxShape.circle,
                  ),

                  child: Icon(
                    _typeIcon,
                    color:
                        _typeColor,
                    size: 24,
                  ),
                ),

                const SizedBox(
                  width: 11,
                ),

                // ------------------------------------------------
                // TITLE + DESCRIPTION
                // ------------------------------------------------

                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.only(
                      top: 1,
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [
                        Text(
                          alert.typeLabel,

                          maxLines: 1,

                          overflow:
                              TextOverflow
                                  .ellipsis,

                          style:
                              const TextStyle(
                            fontSize: 15.5,
                            fontWeight:
                                FontWeight.w700,
                            color:
                                Color(
                              0xFF11194F,
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 3,
                        ),

                        Text(
                          _description,

                          maxLines: 2,

                          overflow:
                              TextOverflow
                                  .ellipsis,

                          style:
                              const TextStyle(
                            fontSize: 11,
                            height: 1.25,
                            color:
                                Color(
                              0xFF555B8E,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  width: 5,
                ),

                // ------------------------------------------------
                // STATUS ONLY
                // ARROW REMOVED
                // ------------------------------------------------

                Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),

                  decoration:
                      BoxDecoration(
                    color:
                        _statusBackground,

                    borderRadius:
                        BorderRadius
                            .circular(
                      9,
                    ),
                  ),

                  child: Row(
                    mainAxisSize:
                        MainAxisSize.min,

                    children: [
                      // Completed icon
                      if (alert.status ==
                          AlertStatus
                              .resolved)
                        const Icon(
                          Icons
                              .check_circle_rounded,
                          size: 12,
                          color:
                              Color(
                            0xFF0CA768,
                          ),
                        )

                      // Active icon
                      else if (alert.status ==
                          AlertStatus
                              .active)
                        const Icon(
                          Icons.circle,
                          size: 7,
                          color:
                              Color(
                            0xFF6744D9,
                          ),
                        ),

                      if (alert.status !=
                          AlertStatus
                              .dismissed)
                        const SizedBox(
                          width: 4,
                        ),

                      Text(
                        _statusLabel,

                        style:
                            TextStyle(
                          color:
                              _statusColor,
                          fontSize: 9.5,
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 9,
            ),

            // ==================================================
            // DIVIDER
            // ==================================================

            Container(
              height: 1,

              color:
                  const Color(
                0xFFEAE9F0,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            // ==================================================
            // LOCATION + TIME
            // ==================================================

            Row(
              children: [
                // ------------------------------------------------
                // LOCATION
                // ------------------------------------------------

                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons
                            .location_on_rounded,

                        color:
                            Color(
                          0xFF6045CF,
                        ),

                        size: 15,
                      ),

                      const SizedBox(
                        width: 4,
                      ),

                      Expanded(
                        child: Text(
                          alert.location,

                          maxLines: 1,

                          overflow:
                              TextOverflow
                                  .ellipsis,

                          style:
                              const TextStyle(
                            fontSize: 10,
                            color:
                                Color(
                              0xFF64688F,
                            ),
                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  width: 7,
                ),

                // ------------------------------------------------
                // TIME
                // ------------------------------------------------

                Expanded(
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .end,

                    children: [
                      const Icon(
                        Icons
                            .access_time_rounded,

                        color:
                            Color(
                          0xFF6045CF,
                        ),

                        size: 15,
                      ),

                      const SizedBox(
                        width: 4,
                      ),

                      Flexible(
                        child: Text(
                          _formattedTime(),

                          maxLines: 1,

                          overflow:
                              TextOverflow
                                  .ellipsis,

                          textAlign:
                              TextAlign.right,

                          style:
                              const TextStyle(
                            fontSize: 10,
                            color:
                                Color(
                              0xFF64688F,
                            ),
                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ==================================================
            // CONTACT NAMES REMOVED
            // ==================================================
          ],
        ),
      ),
    );
  }
}

// ============================================================
// HEADER WAVE CLIPPER
// ============================================================

class _HeaderWaveClipper
    extends CustomClipper<Path> {
  @override
  Path getClip(
    Size size,
  ) {
    final path = Path();

    path.moveTo(
      0,
      0,
    );

    // Reduced wave height
    path.lineTo(
      0,
      size.height - 23,
    );

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height - 1,
      size.width * 0.5,
      size.height - 11,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 24,
      size.width,
      size.height - 3,
    );

    path.lineTo(
      size.width,
      0,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(
    covariant CustomClipper<Path>
        oldClipper,
  ) {
    return false;
  }
}