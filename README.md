# POC-01: RVC + W-Okada Realtime Voice Changer

Este proyecto implementa una solución completa de clonación y cambio de voz en tiempo real utilizando Inteligencia Artificial, optimizada para hardware NVIDIA (RTX 4070 Ti) y Apple Silicon (M1/M2/M3).

## Estructura del Proyecto
- `01-rvc-webui/`: Motor de entrenamiento y conversión (Retreival-based Voice Conversion).
- `02-w-okada-realtime/`: Interfaz de usuario para procesamiento de voz en tiempo real.
- `03-audio-routing/`: Drivers y herramientas para ruteo de audio virtual.
- `.venv/`: Entorno virtual único (Python 3.10) que sirve a todas las herramientas.

---

## Requisitos Previos
### Windows
1. **Hardware**: GPU NVIDIA (Recomendado 8GB+ VRAM).
2. **Gestor**: [uv](https://github.com/astral-sh/uv) instalado.
3. **Compilador**: Visual Studio Build Tools (C++).

### macOS
1. **Hardware**: Apple Silicon (Mx) o Intel.
2. **Gestor**: [uv](https://github.com/astral-sh/uv) y [Homebrew](https://brew.sh/).

---

## Instalación y Configuración
Ejecuta el script de inicialización según tu sistema:

**Windows (PowerShell):**
```powershell
./setup_environment.ps1
```

**macOS (Terminal):**
```bash
chmod +x setup_environment.sh
./setup_environment.sh
```

---

## Cómo Ejecutar (One-Click Start)
Para lanzar todo el ecosistema (RVC WebUI y W-Okada) simultáneamente:

**Windows:**
```powershell
./start_poc.ps1
```

**macOS:**
```bash
./start_poc.sh
```

---

## 📚 Tutoriales y Guías Detalladas
Para profundizar en cada herramienta, consulta los manuales específicos en la carpeta `Tutorials/`:

- **[Guía de Entrenamiento (RVC)](./Tutorials/01-RVC-WebUI/TRAINING_GUIDE.md)**: Cómo crear tus propios modelos `.pth`.
- **[Guía de Optimización (W-Okada)](./Tutorials/02-W-Okada/REALTIME_OPTIMIZATION.md)**: Cómo configurar el audio para tiempo real sin lag.

---

## Guía de Uso por Etapas

### Etapa 1: Entrenamiento de Modelos (RVC WebUI)
Si quieres clonar una voz específica, necesitas entrenar un modelo o descargar uno existente.
- **Acceso**: `http://localhost:7865`
- **Uso**: Ve a la pestaña **Model Inference**, selecciona un modelo y carga un audio.
- **Instalación de Voces**: Copia tus archivos `.pth` en la carpeta `01-rvc-webui/weights/` y haz clic en **"Refresh voice list"**.

### 📥 ¿Dónde descargar voces listas para usar?
Puedes encontrar miles de voces en:
1. [AI Hub Discord / HuggingFace](https://huggingface.co/models?search=rvc)
2. [VoiceModels.com](https://voicemodels.com)
3. [Discord AI Hub Community](https://discord.gg/aihub)

**Instrucciones**: Descarga el archivo `.pth` y el archivo `.index` (si existe) y colócalos en `01-rvc-webui/weights/`.

### Etapa 2: Cambio de Voz en Tiempo Real (W-Okada)
Aquí cargas el modelo entrenado para hablar en vivo.
- **Acceso**: `http://localhost:18888`
- **Configuración Recomendada**:
  - **GPU**: `cuda` (NVIDIA) o `mps` (Apple Silicon).
  - **F0 Detector**: `rmvpe`.
  - **Chunk Size**: `64` o `128` (para latencia mínima).

### Etapa 3: Ruteo de Audio (Teams / Discord)
1. Instala el driver en `03-audio-routing`.
2. En W-Okada, pon **Output** como `CABLE Input`.
3. En la app de chat, pon **Microphone** como `CABLE Output`.

---

## Notas Técnicas (Versiones Críticas)
Este proyecto utiliza versiones fijas para garantizar estabilidad:
- **Python**: 3.10
- **Torch**: 2.0.1+cu118 (Windows) / Native (Mac)
- **NumPy**: 1.23.5 | **Numba**: 0.56.4 | **Gradio**: 3.34.0
