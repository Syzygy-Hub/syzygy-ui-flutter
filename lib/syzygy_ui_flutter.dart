/// Flutter component library with design tokens, light, dark and high-contrast
/// themes, and no third-party dependencies.
library;

// Theme
export 'src/theme/theme.dart';

// Tokens
export 'src/tokens/colors.dart';
export 'src/tokens/color_tokens.dart';
export 'src/tokens/typography.dart';
export 'src/tokens/spacing.dart';
export 'src/tokens/radius.dart';
export 'src/tokens/elevation.dart';
export 'src/tokens/opacity.dart';
export 'src/tokens/border_width.dart';
export 'src/tokens/icon_size.dart';
export 'src/tokens/animation.dart';

// Buttons
export 'src/components/buttons/primary_button.dart';
export 'src/components/buttons/secondary_button.dart';
export 'src/components/buttons/destructive_button.dart';
export 'src/components/buttons/ghost_button.dart';
export 'src/components/buttons/icon_button.dart';
export 'src/components/buttons/app_floating_action_button.dart';

// Inputs
export 'src/components/inputs/text_input.dart';
export 'src/components/inputs/secure_input.dart';
export 'src/components/inputs/search_input.dart';
export 'src/components/inputs/toggle_switch.dart';
export 'src/components/inputs/checkbox_input.dart';
export 'src/components/inputs/radio_button_input.dart';
export 'src/components/inputs/slider_input.dart';
export 'src/components/inputs/dropdown.dart';
export 'src/components/inputs/segmented_control.dart';
export 'src/components/inputs/quantity_stepper.dart';
export 'src/components/inputs/text_area.dart';
export 'src/components/inputs/otp_input.dart';
export 'src/components/inputs/tag_input.dart';
export 'src/components/inputs/date_picker_field.dart';
export 'src/components/inputs/time_picker_field.dart';
export 'src/components/inputs/app_form_field.dart';
export 'src/components/inputs/validated_form_field.dart';
export 'src/components/inputs/password_strength_indicator.dart';
export 'src/components/inputs/phone_input.dart';
export 'src/components/inputs/currency_input.dart';

// Display
export 'src/components/display/avatar.dart';
export 'src/components/display/divider_line.dart';
export 'src/components/display/chip.dart';
export 'src/components/display/list_row.dart';
export 'src/components/display/section_header.dart';
export 'src/components/display/lazy_image_view.dart';
export 'src/components/display/formatted_date_text.dart';
export 'src/components/display/star_rating_view.dart';
export 'src/components/display/count_badge.dart';
export 'src/components/display/avatar_group.dart';
export 'src/components/display/stats_card.dart';
export 'src/components/display/page_control.dart';
export 'src/components/display/accordion.dart';
export 'src/components/display/timeline.dart';
export 'src/components/display/color_swatch_view.dart';

// Feedback
export 'src/components/feedback/loading_view.dart';
export 'src/components/feedback/empty_state_view.dart';
export 'src/components/feedback/toast_view.dart';
export 'src/components/feedback/progress_bar.dart';
export 'src/components/feedback/pull_to_refresh.dart';
export 'src/components/feedback/error_state_view.dart' hide errorStateLayout;
export 'src/components/feedback/skeleton_view.dart';
export 'src/components/feedback/circular_progress.dart';
export 'src/components/feedback/inline_alert.dart';
export 'src/components/feedback/app_snackbar.dart';
export 'src/components/feedback/network_status_banner.dart';
export 'src/components/feedback/confirm_dialog.dart';
export 'src/components/feedback/syzygy_error_view.dart';
export 'src/components/feedback/connectivity_banner.dart';
export 'src/components/feedback/load_state_view.dart';

// Lists
export 'src/components/lists/paged_list.dart';

// Cards
export 'src/components/cards/card_view.dart';

// Badges
export 'src/components/badges/badge.dart';

// Overlay
export 'src/components/overlay/modal_dialog.dart';
export 'src/components/overlay/bottom_sheet.dart';
export 'src/components/overlay/action_sheet.dart';
export 'src/components/overlay/popover.dart';
export 'src/components/overlay/app_tooltip.dart';

// Navigation
export 'src/components/navigation/back_button.dart';
export 'src/components/navigation/tab_bar_item.dart';
export 'src/components/navigation/tab_bar.dart';
export 'src/components/navigation/syzygy_app_bar.dart';
export 'src/components/navigation/pager_view.dart';
export 'src/components/navigation/side_menu.dart';
export 'src/components/navigation/floating_tab_bar.dart';
export 'src/components/navigation/step_indicator.dart';
export 'src/components/navigation/breadcrumbs.dart';

// Layout
export 'src/components/layout/keyboard_avoiding_scroll_view.dart';
export 'src/components/layout/adaptive_stack.dart';
export 'src/components/layout/flow_layout.dart';
export 'src/components/layout/sticky_header.dart';
export 'src/components/layout/safe_area_wrapper.dart';
export 'src/components/layout/labeled_divider.dart';

// Transitions
export 'src/transitions/navigation_transitions.dart';

// Input parsing
export 'src/utils/input_parsing.dart' hide toAsciiDigits;
export 'src/utils/form_validation.dart';

// Dates
export 'src/utils/date_formatter.dart';

// Version
export 'src/version.dart';
