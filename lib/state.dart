import 'package:flutter/material.dart';

// Este notificador controla si el Modo Bienestar (ocultar likes/comentarios) está activo
final ValueNotifier<bool> hideMetricsNotifier = ValueNotifier<bool>(true);

// Este notificador controla el Modo Zen (desconexión total)
final ValueNotifier<bool> zenModeNotifier = ValueNotifier<bool>(false);
