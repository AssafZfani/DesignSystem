import 'package:flutter/material.dart';

class SliderView extends StatefulWidget {
  final List<Widget> children;
  final int currentPage;

  const SliderView({
    super.key,
    required this.children,
    required this.currentPage,
  });

  @override
  State<SliderView> createState() => _SliderViewState();
}

class _SliderViewState extends State<SliderView> with TickerProviderStateMixin {
  late int _currentPage;
  late int _previousPage;
  late AnimationController _controller;
  late Animation<double> _fadeOutAnimation;
  late Animation<double> _fadeInAnimation;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.currentPage;
    _previousPage = widget.currentPage;

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fadeOutAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuint));

    _fadeInAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuint));

    _controller.value = 1.0; // Ensure the initial state is fully visible
  }

  @override
  void didUpdateWidget(covariant SliderView oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.currentPage != _currentPage) {
      setState(() {
        _previousPage = _currentPage;
        _currentPage = widget.currentPage;

        _controller.reset();
        _controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (_previousPage != _currentPage)
          _buildPageTransition(
            widget.children[_previousPage],
            begin: Offset.zero,
            end: _currentPage > _previousPage
                ? const Offset(0.2, 0.0)
                : const Offset(-0.2, 0.0),
            fadeAnimation: _fadeOutAnimation,
          ),
        _buildPageTransition(
          widget.children[_currentPage],
          begin: _currentPage > _previousPage
              ? const Offset(-0.2, 0.0)
              : const Offset(0.2, 0.0),
          end: Offset.zero,
          fadeAnimation: _fadeInAnimation,
        ),
      ],
    );
  }

  Widget _buildPageTransition(
    Widget child, {
    required Offset begin,
    required Offset end,
    required Animation<double> fadeAnimation,
  }) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return SlideTransition(
          position: Tween<Offset>(begin: begin, end: end).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeOutQuint),
          ),
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
