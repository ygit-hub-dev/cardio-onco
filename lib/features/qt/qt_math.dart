import 'dart:math';

double qtcBazett({required double qtMs, required double rrSec}) {
  if (qtMs <= 0 || rrSec <= 0) return double.nan;
  return qtMs / sqrt(rrSec);
}

double qtcFridericia({required double qtMs, required double rrSec}) {
  if (qtMs <= 0 || rrSec <= 0) return double.nan;
  return qtMs / pow(rrSec, 1 / 3);
}

/// Variation relative du GLS en % (valeurs absolues attendues, ex: 20.0 pour -20%)
double deltaGLSPercent({
  required double baselineAbsGLS,
  required double currentAbsGLS,
}) {
  if (baselineAbsGLS <= 0 || currentAbsGLS < 0) return double.nan;
  return ((baselineAbsGLS - currentAbsGLS) / baselineAbsGLS) * 100.0;
}