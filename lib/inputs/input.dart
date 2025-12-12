import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_design/base/animation_widget.dart';
import 'package:mobile_design/buttons/text_button.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/corner_radius/corner_radius.dart';
import 'package:mobile_design/margins/padding.dart';
import 'package:mobile_design/res/svgs.dart';
import 'package:mobile_design/typography/typography.dart';

class ClInput extends AnimationWidget {
  final InputType type;
  final InputState state;
  final String? label;
  final String? hint;
  final String? text;
  final String? errorText;
  final String? helperText;
  final bool isRight;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool obscured;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final bool requestFocus;
  final String? autofillHint;
  final FocusNode? focusNode;

  ClInput({
    super.key,
    this.type = InputType.Primary,
    this.state = InputState.Default,
    this.label,
    this.hint,
    this.text,
    this.errorText,
    this.helperText,
    this.isRight = true,
    this.keyboardType,
    this.onChanged,
    this.onSubmitted,
    this.obscured = false,
    this.inputFormatters,
    this.maxLength,
    this.requestFocus = false,
    this.autofillHint,
    this.focusNode,
  }) : super(isEnabled: state != InputState.Disabled);

  @override
  State<ClInput> createState() => _ClInputState();
}

class _ClInputState extends AnimationWidgetState<ClInput> {
  late InputState state;
  late TextEditingController _controller;
  late bool hidden;
  bool isButtonVisible = true;
  bool _isMovedUp = false;
  bool _isMovedUp2 = false;
  bool _isMovedDown = false;
  bool isArrowPressed = false;
  bool isTapOutsideDisabled = false;
  late final AnimationController arrowControllerDown;
  late final AnimationController arrowControllerCancel;
  late final Animation<double> arrowAnimationDown;
  late final Animation<double> arrowAnimationCancel;
  late final AudioPlayer _audioPlayer;
  bool isCloseIconPressed = false;

  @override
  void initState() {
    super.initState();
    state = widget.state;
    focusNode = widget.focusNode ?? FocusNode();
    focusNode?.addListener(_onFocusChange);
    if (widget.requestFocus) {
      focusNode?.requestFocus();
    }
    _controller = TextEditingController(text: widget.text);
    hidden = widget.obscured;
    _initializeControllers();
    _initializeAnimations();
    arrowControllerCancel.forward();
    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    focusNode?.removeListener(_onFocusChange);
    focusNode?.dispose();
    _controller.dispose();
    arrowControllerDown.dispose();
    arrowControllerCancel.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ClInput oldWidget) {
    if (oldWidget.state != widget.state) {
      setState(() {
        state = widget.state;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  double get startScale => 0.96;

  void _initializeControllers() {
    arrowControllerDown = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    arrowControllerCancel = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  void _initializeAnimations() {
    arrowAnimationDown = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: arrowControllerDown, curve: Curves.easeOutQuint),
    );

    arrowAnimationCancel = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: arrowControllerCancel,
        curve: Curves.easeOutQuint,
      ),
    );
  }

  @override
  VoidCallback get onTap => () {
    if (!widget.isEnabled) {
      return;
    }
    setState(() {
      isPressed = false;
    });
    controllerDown.reset();
    controllerCancel.forward();
  };

  @override
  Widget build(BuildContext context) => widget.type == InputType.Search
      ? Container(
          width: 300,
          child: Directionality(
            textDirection: widget.isRight
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: Stack(
              children: [
                AnimatedContainer(
                  curve: Curves.easeOutQuint,
                  duration: Duration(milliseconds: 400),
                  width:
                      widget.type == InputType.Search &&
                          state == InputState.Active
                      ? 256
                      : 300,
                  child: super.build(context),
                ),
                if (widget.type == InputType.Search)
                  Positioned(
                    top: 0,
                    bottom: 0,
                    left: widget.isRight
                        ? state == InputState.Active
                              ? 0
                              : -44
                        : null,
                    right: widget.isRight
                        ? null
                        : state == InputState.Active
                        ? 0
                        : -44,
                    child: AnimatedSlide(
                      curve: Curves.easeOutQuint,
                      offset: state == InputState.Active
                          ? Offset(0, 0)
                          : Offset(-1, 0),
                      duration: Duration(milliseconds: 400),
                      child: AnimatedOpacity(
                        opacity: state == InputState.Active ? 1 : 0,
                        duration: Duration(milliseconds: 400),
                        curve: Curves.easeOutQuint,
                        child: Row(
                          children: [
                            SizedBox(width: 8),
                            ClTextButton(
                              text: widget.isRight ? 'ביטול' : 'Cancel',
                              onTap: () {
                                setState(() {
                                  state = widget.state;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        )
      : super.build(context);

  @override
  Widget get child => Material(
    color: DSColors.neutral_0,
    child: Directionality(
      textDirection: widget.isRight ? TextDirection.rtl : TextDirection.ltr,
      child: Column(
        children: [
          if (widget.label != null) ...[
            Row(
              children: [Body3_Emphasize(widget.label, color: DSColors.fg01)],
            ),
            SizedBox(height: 8),
          ],
          wrapper(
            Stack(
              children: [
                Positioned.fill(
                  child: AnimatedContainer(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        getBorderRadiusByType(),
                      ),
                      border: Border.all(
                        color: getBorderColorByState(),
                        width: getBorderWidthByState(),
                      ),
                      color: getColorByState(),
                    ),
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeOutQuint,
                  ),
                ),
                TextFormField(
                  autocorrect: widget.autofillHint != null,
                  autofillHints: widget.autofillHint != null
                      ? [widget.autofillHint!]
                      : null,
                  cursorColor: DSColors.text_primary,
                  controller: _controller,
                  decoration: InputDecoration(
                    suffixIconConstraints: BoxConstraints(
                      maxWidth: isSearchType() ? 40 : 48,
                      minWidth: isSearchType() ? 40 : 0,
                      maxHeight: isSearchType() ? 40 : 48,
                      minHeight: isSearchType() ? 40 : 0,
                    ),
                    prefixIconConstraints: BoxConstraints(
                      maxWidth: isSearchType() ? 40 : 48,
                      minWidth: isSearchType() ? 40 : 0,
                      maxHeight: isSearchType() ? 40 : 48,
                      minHeight: isSearchType() ? 40 : 0,
                    ),
                    contentPadding: getContentPadding(),
                    counterText: '',
                    disabledBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintStyle: getTextStyle(true),
                    hintText: widget.hint != null ? ' ${widget.hint}' : null,
                    hoverColor: Colors.transparent,
                    isCollapsed: isSearchType(),
                    prefixIcon: isSearchType() ? getPrefixIcon() : null,
                    suffixIcon:
                        (widget.type == InputType.Chat ||
                            (_controller.text.isNotEmpty &&
                                (widget.obscured ||
                                    state == InputState.Active ||
                                    isSearchType())))
                        ? getSuffixIcon()
                        : null,
                  ),
                  enabled: widget.isEnabled,
                  enableSuggestions: widget.autofillHint != null,
                  focusNode: focusNode,
                  inputFormatters: widget.inputFormatters,
                  keyboardType: widget.keyboardType,
                  maxLength: widget.maxLength ?? TextField.noMaxLength,
                  maxLengthEnforcement: MaxLengthEnforcement.enforced,
                  maxLines: widget.type == InputType.Chat ? 5 : 1,
                  minLines: 1,
                  obscureText: hidden,
                  onChanged: (value) {
                    setState(() {});
                    widget.onChanged?.call(value);
                  },
                  onFieldSubmitted: (value) {
                    setState(() {});
                    widget.onSubmitted?.call(value);
                  },
                  onTapOutside: (_) async {
                    await Future.delayed(Duration(milliseconds: 100));
                    if (isTapOutsideDisabled || !mounted) return;
                    focusNode?.unfocus();
                    setState(() {
                      isButtonVisible = true;
                      state = widget.state;
                    });
                  },
                  style: getTextStyle(false),
                  textAlign: widget.isRight ? TextAlign.right : TextAlign.left,
                  textAlignVertical: isSearchType()
                      ? TextAlignVertical.center
                      : null,
                ),
                Positioned.fill(
                  child: Visibility(
                    visible: isButtonVisible,
                    child: InkWell(
                      overlayColor: WidgetStateProperty.all(Colors.transparent),
                      onTap: () {
                        if (!widget.isEnabled) {
                          return;
                        }
                        setState(() {
                          isButtonVisible = false;
                          isPressed = true;
                          state = InputState.Active;
                        });
                        controllerCancel.reset();
                        controllerDown.forward();
                        onTap.call();
                        focusNode?.requestFocus();
                      },
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.type == InputType.Chat,
                  child: Positioned(
                    right: widget.isRight ? null : 0,
                    left: widget.isRight ? 0 : null,
                    bottom: 8,
                    child: ScaleTransition(
                      scale: isArrowPressed
                          ? arrowAnimationDown
                          : arrowAnimationCancel,
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: Paddings.padding3,
                        ),
                        child: InkWell(
                          onTap: () async {
                            if (!widget.isEnabled || _controller.text.isEmpty) {
                              return;
                            }
                            setState(() {
                              isArrowPressed = false;
                            });
                            arrowControllerDown.reset();
                            arrowControllerCancel.forward();
                            widget.onSubmitted?.call(_controller.text);
                            _controller.clear();
                            _isMovedUp2 = false;
                            setState(() {
                              _isMovedUp = !_isMovedUp;
                            });
                            await _audioPlayer.play(
                              AssetSource('sounds/chat_send.wav'),
                            );
                          },
                          onTapDown: (_) {
                            isTapOutsideDisabled = true;
                            if (!widget.isEnabled || _controller.text.isEmpty) {
                              return;
                            }
                            setState(() {
                              isArrowPressed = true;
                            });
                            arrowControllerCancel.reset();
                            arrowControllerDown.forward();
                          },
                          onTapCancel: () {
                            if (!widget.isEnabled || _controller.text.isEmpty) {
                              return;
                            }
                            setState(() {
                              isArrowPressed = false;
                            });
                            arrowControllerDown.reset();
                            arrowControllerCancel.forward();
                          },
                          child: Stack(
                            children: [
                              AnimatedContainer(
                                curve: Curves.easeOutQuint,
                                duration: Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: getChatCircleColor(),
                                  shape: BoxShape.circle,
                                ),
                                padding: EdgeInsets.all(Paddings.padding3),
                                child: SizedBox(width: 16, height: 16),
                              ),
                              AnimatedPositioned(
                                top: _isMovedDown
                                    ? 40
                                    : _isMovedUp
                                    ? -24
                                    : 8,
                                right: 0,
                                left: 0,
                                duration: Duration(
                                  milliseconds: _isMovedDown
                                      ? 0
                                      : _isMovedUp2
                                      ? 500
                                      : (_isMovedUp ? 300 : 0),
                                ),
                                curve: _isMovedUp2
                                    ? Curves.easeOutQuint
                                    : Curves.easeInQuint,
                                child: SvgPicture.asset(
                                  Svgs.arrow_up_bold,
                                  width: 16,
                                  height: 16,
                                  colorFilter: ColorFilter.mode(
                                    state == InputState.Disabled
                                        ? DSColors.fg_disabled02
                                        : _controller.text.isEmpty
                                        ? DSColors.fg_disabled01
                                        : DSColors.fg00,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                onEnd: () {
                                  isTapOutsideDisabled = false;
                                  if (_isMovedUp) {
                                    setState(() {
                                      _isMovedUp = false;
                                      _isMovedDown = true;
                                      _isMovedUp2 = true;
                                    });
                                    Future.delayed(
                                      Duration(milliseconds: 0),
                                      () {
                                        if (!mounted) return;
                                        setState(() {
                                          _isMovedDown = false;
                                        });
                                      },
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (widget.errorText != null || widget.helperText != null) ...[
            SizedBox(height: 8),
            Row(
              children: [
                Body3_Default(
                  widget.errorText != null
                      ? widget.errorText
                      : widget.helperText,
                  color: widget.errorText != null
                      ? DSColors.alert01
                      : DSColors.fg02,
                ),
              ],
            ),
          ],
        ],
      ),
    ),
  );

  void _onFocusChange() {
    setState(() {
      state = focusNode!.hasFocus ? InputState.Active : widget.state;
    });
  }

  double getBorderRadiusByType() => widget.type == InputType.Primary
      ? CornerRadius.cornerRadius3
      : widget.type == InputType.Chat
      ? CornerRadius.cornerRadius6
      : CornerRadius.cornerRadiusFull;

  EdgeInsets getContentPadding() =>
      EdgeInsets.all(isSearchType() ? 0 : Paddings.padding4);

  OutlineInputBorder getBorder() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(CornerRadius.cornerRadius3),
    borderSide: BorderSide(
      width: getBorderWidthByState(),
      color: getBorderColorByState(),
    ),
  );

  Color getColorByState() => isPressed && state != InputState.Error
      ? DSColors.bg_pressed03
      : switch (state) {
          InputState.Default => DSColors.bg05,
          InputState.Active => DSColors.bg00,
          InputState.Disabled => DSColors.bg_disabled01,
          InputState.Error => DSColors.alert03,
        };

  double getBorderWidthByState() => switch (state) {
    InputState.Active => 2,
    InputState.Error => 1,
    _ => 0,
  };

  Color getBorderColorByState() => isPressed
      ? Colors.transparent
      : switch (state) {
          InputState.Active => DSColors.border01,
          InputState.Error => DSColors.alert02,
          _ => Colors.transparent,
        };

  TextStyle getTextStyle(bool isHint) => TextStyle(
    fontSize: 16,
    height: 1.5,
    letterSpacing: -0.3,
    fontVariations: [FontVariation.weight(400)],
    color: !widget.isEnabled
        ? DSColors.fg_disabled01
        : isHint
        ? DSColors.fg03
        : DSColors.fg01,
  );

  Widget getPrefixIcon() => Container(
    padding: EdgeInsets.only(
      top: Paddings.padding4,
      bottom: Paddings.padding4,
      right: widget.isRight ? Paddings.padding4 : Paddings.padding2,
      left: widget.isRight ? Paddings.padding2 : Paddings.padding4,
    ),
    child: SvgPicture.asset(
      Svgs.search_bold,
      width: 16,
      height: 16,
      colorFilter: ColorFilter.mode(
        state == InputState.Disabled ? DSColors.fg_disabled01 : DSColors.fg01,
        BlendMode.srcIn,
      ),
    ),
  );

  Widget getSuffixIcon() => widget.type == InputType.Chat
      ? Container(width: 48, height: 32)
      : InkWell(
          onTap: () {
            if (widget.obscured) {
              setState(() {
                hidden = !hidden;
              });
              return;
            }
            _controller.clear();
            widget.onChanged?.call('');
            setState(() {
              isCloseIconPressed = false;
            });
          },
          onTapDown: (_) {
            setState(() {
              isCloseIconPressed = true;
            });
          },
          onTapCancel: () {
            setState(() {
              isCloseIconPressed = false;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: Paddings.padding4),
            child: SvgPicture.asset(
              widget.obscured
                  ? (hidden ? Svgs.show : Svgs.hide)
                  : Svgs.close_inverted,
              width: 16,
              height: 16,
              colorFilter: ColorFilter.mode(
                isCloseIconPressed ? DSColors.bg_pressed02 : DSColors.bg03,
                BlendMode.srcIn,
              ),
            ),
          ),
        );

  Color getChatCircleColor() => state == InputState.Disabled
      ? DSColors.bg_disabled02
      : _controller.text.isEmpty
      ? DSColors.bg_disabled01
      : DSColors.bg01;

  Widget wrapper(Widget child) => widget.type != InputType.Primary
      ? Container(child: child, color: DSColors.neutral_0)
      : ScaleTransition(
          scale: isPressed ? animationDown : animationCancel,
          child: child,
        );

  bool isSearchType() =>
      widget.type == InputType.Search || widget.type == InputType.Search_Filter;
}

enum InputState { Default, Active, Disabled, Error }

enum InputType { Primary, Chat, Search, Search_Filter }
