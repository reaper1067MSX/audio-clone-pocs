# 🎙️ Optimización: W-Okada (Tiempo Real)

Guía para obtener la mejor calidad de voz en vivo con latencia mínima.

## 1. El Secreto del Tono (TUNE)
- **Hombre a Mujer**: +12 o +14.
- **Mujer a Hombre**: -12.

## 2. Ajustes de Performance (RTX 4070 Ti)
- **Device**: `cuda:0`
- **F0 Detector**: `rmvpe`
- **Chunk Size**: 64 o 128 (Latencia mínima).
- **Extra Data**: 4096-8192 (Para mejor entonación).

## 3. Calidad de Identidad (Index)
- Usa un **Index Rate** de `0.5` a `0.7` para mantener la esencia de la voz sin sonar rígido.
