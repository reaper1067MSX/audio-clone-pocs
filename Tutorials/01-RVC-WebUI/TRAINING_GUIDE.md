# 🏗️ Guía de Entrenamiento: RVC WebUI

Esta guía explica cómo convertir una grabación de audio en un modelo de voz de RVC.

## 1. Preparación del Dataset
- **Calidad**: Audio limpio, sin música.
- **Cantidad**: 1-20 minutos de audio `.wav`.

## 2. Parámetros de Entrenamiento (Elite)
Con tu **RTX 4070 Ti**, usa:
- **Batch Size**: 12 o 16.
- **F0 Method**: `rmvpe_gpu`.
- **Epochs**: 200-500 según el tamaño del dataset.

## 3. Pasos en la WebUI
1. Pestaña **Train**.
2. **Process Data** -> **Feature Extraction** -> **Train Model**.

---
*Para optimizar el rendimiento del entrenamiento, consulta el manual de optimización en esta misma carpeta.*
