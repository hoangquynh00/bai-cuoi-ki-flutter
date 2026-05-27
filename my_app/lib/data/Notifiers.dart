import 'package:flutter/material.dart';

ValueNotifier<int> selectedPageNotifiers = ValueNotifier(0);
ValueNotifier<bool> isDarkMoodNotifiers = ValueNotifier(false);

ValueNotifier<String> userRoleNotifier = ValueNotifier("user");
ValueNotifier<String> authTokenNotifier = ValueNotifier("");