// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:nammawave/themes/apptheme.dart';

// class NammaAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final String locationName;
//   final int notificationCount;
//   final VoidCallback? onLocationTap;
//   final VoidCallback? onNotificationTap;

//   const NammaAppBar({
//     Key? key,
//     required this.locationName,
//     this.notificationCount = 0,
//     this.onLocationTap,
//     this.onNotificationTap,
//   }) : super(key: key);

//   @override
//   Size get preferredSize => const Size.fromHeight(80);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
//       decoration: const BoxDecoration(
//         gradient: AppColors.bgGradient,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [

//           /// Location Section
//           GestureDetector(
//             onTap: onLocationTap,
//             child: Row(
//               children: [
//                 const Icon(
//                   Icons.location_on_rounded,
//                   color: AppColors.orange,
//                   size: 26,
//                 ),
//                 const SizedBox(width: 8),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "Current Location",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: AppColors.textMuted,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Text(
//                           locationName,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                         const SizedBox(width: 4),
//                         const Icon(
//                           Icons.keyboard_arrow_down,
//                           color: AppColors.textMuted,
//                           size: 18,
//                         )
//                       ],
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           /// Notification Bell
//           GestureDetector(
//             onTap: onNotificationTap,
//             child: Stack(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: AppColors.bgCardLight,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: AppColors.borderStrong),
//                   ),
//                   child: const Icon(
//                     Icons.notifications_none_rounded,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),

//                 if (notificationCount > 0)
//                   Positioned(
//                     right: 0,
//                     top: 0,
//                     child: Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: const BoxDecoration(
//                         color: AppColors.orange,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Text(
//                         notificationCount > 9
//                             ? "9+"
//                             : notificationCount.toString(),
//                         style: const TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:nammawave/themes/apptheme.dart';

class NammaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String locationName;
  final int notificationCount;
  final VoidCallback? onLocationTap;
  final VoidCallback? onNotificationTap;

  const NammaAppBar({
    Key? key,
    required this.locationName,
    this.notificationCount = 10,
    this.onLocationTap,
    this.onNotificationTap,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 44, left: 16, right: 16, bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.glass, // semi transparent
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.bg.withOpacity(0.90),
            AppColors.bg.withOpacity(0.75),
          ],
        ),
        // border: Border(
        //   bottom: BorderSide(color: AppColors.glassBorder, width: 1),
        // ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Logo + Location Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Logo Row: pin icon + "NammaNow" text
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.orange,
                    size: 26,
                  ),
                  const SizedBox(width: 4),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Namma',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.2,
                          ),
                        ),
                        TextSpan(
                          text: 'Now',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.orange,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 2),

              /// Location row below logo
              GestureDetector(
                onTap: onLocationTap,
                child: Row(
                  children: [
                    const SizedBox(
                      width: 30,
                    ), // align under the text, not the pin icon
                    const Icon(
                      Icons.place_outlined,
                      color: AppColors.textMuted,
                      size: 13,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      locationName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.textMuted,
                      size: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),

          /// Notification Bell
          // GestureDetector(
          //   onTap: onNotificationTap,
          //   child: Stack(
          //     clipBehavior: Clip.none,
          //     children: [
          //       Container(
          //         padding: const EdgeInsets.all(10),
          //         decoration: BoxDecoration(
          //           color: AppColors.bgCardLight,
          //           shape: BoxShape.circle,
          //           border: Border.all(color: AppColors.borderStrong),
          //         ),
          //         child: const Icon(
          //           Icons.notifications_none_rounded,
          //           color: AppColors.textPrimary,
          //           size: 22,
          //         ),
          //       ),

          //       if (notificationCount > 0)
          //         Positioned(
          //           right: 0,
          //           top: 0,
          //           child: Container(
          //             padding: const EdgeInsets.all(4),
          //             decoration: const BoxDecoration(
          //               color: AppColors.orange,
          //               shape: BoxShape.circle,
          //             ),
          //             child: Text(
          //               notificationCount > 9
          //                   ? "9+"
          //                   : notificationCount.toString(),
          //               style: const TextStyle(
          //                 fontSize: 10,
          //                 fontWeight: FontWeight.bold,
          //                 color: Colors.white,
          //               ),
          //             ),
          //           ),
          //         ),
          //     ],
          //   ),
          // ),
          NotificationBell(notificationCount: 11),
        ],
      ),
    );
  }
}

class NotificationBell extends StatefulWidget {
  final int notificationCount;
  final VoidCallback? onTap;

  const NotificationBell({Key? key, this.notificationCount = 0, this.onTap})
    : super(key: key);

  @override
  State<NotificationBell> createState() => _NotificationBellState();
}

class _NotificationBellState extends State<NotificationBell>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _shakeAnimation =
        TweenSequence([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: -0.12), weight: 1),
          TweenSequenceItem(tween: Tween(begin: -0.12, end: 0.12), weight: 2),
          TweenSequenceItem(tween: Tween(begin: 0.12, end: -0.10), weight: 2),
          TweenSequenceItem(tween: Tween(begin: -0.10, end: 0.08), weight: 2),
          TweenSequenceItem(tween: Tween(begin: 0.08, end: 0.0), weight: 1),
        ]).animate(
          CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
        );
  }

  @override
  void didUpdateWidget(NotificationBell oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Shake when new notifications arrive
    if (widget.notificationCount > oldWidget.notificationCount) {
      _shakeController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _handleTap() {
    _shakeController.forward(from: 0);
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _shakeAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _shakeAnimation.value,
            alignment: Alignment.topCenter,
            child: child,
          );
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// Bell Container
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.bgCardLight,
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.notificationCount > 0
                      ? AppColors.orange.withOpacity(0.4)
                      : AppColors.glassBorder,
                  width: 1.5,
                ),
                boxShadow: widget.notificationCount > 0
                    ? [
                        BoxShadow(
                          color: AppColors.orange.withOpacity(0.15),
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                widget.notificationCount > 0
                    ? Icons.notifications_rounded
                    : Icons.notifications_none_rounded,
                color: widget.notificationCount > 0
                    ? AppColors.textPrimary
                    : AppColors.textMuted,
                size: 22,
              ),
            ),

            /// Badge
            if (widget.notificationCount > 0)
              Positioned(
                right: -2,
                top: -2,
                child: _NotificationBadge(count: widget.notificationCount),
              ),
          ],
        ),
      ),
    );
  }
}

class _NotificationBadge extends StatefulWidget {
  final int count;
  const _NotificationBadge({required this.count});

  @override
  State<_NotificationBadge> createState() => _NotificationBadgeState();
}

class _NotificationBadgeState extends State<_NotificationBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _popController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _popController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _popController,
      curve: Curves.elasticOut,
    );
    _popController.forward();
  }

  @override
  void didUpdateWidget(_NotificationBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count != oldWidget.count) {
      _popController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _popController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.count > 99
        ? '99+'
        : widget.count > 9
        ? '9+'
        : widget.count.toString();

    final bool isSmall = widget.count <= 9;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        constraints: BoxConstraints(minWidth: isSmall ? 18 : 22, minHeight: 18),
        padding: EdgeInsets.symmetric(horizontal: isSmall ? 0 : 4, vertical: 2),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF6B2C), Color(0xFFFF3D00)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.orange.withOpacity(0.5),
              blurRadius: 6,
              spreadRadius: 0,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.0,
          ),
        ),
      ),
    );
  }
}
