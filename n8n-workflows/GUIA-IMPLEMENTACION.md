# Co-Creador Científico Humano-IA

## Guía de Implementación Completa

---

## 1. Requisitos Previos

### Software Necesario
- [x] Docker Desktop (ya lo tienes)
- [x] n8n local (ya lo tienes)
- [x] API Key de OpenRouter

### Opcional (mejora la experiencia)
- [ ] Pandoc (para exportar a DOCX/PDF/LaTeX)
- [ ] Qdrant (para memoria vectorial)

---

## 2. Estructura de Carpetas

Crea la siguiente estructura en tu máquina:

```
co-creador-cientifico/
├── docker-compose.yml
├── knowledge-base/           # Tus archivos .txt de conocimiento
│   ├── Thesis Statements.txt
│   ├── Commas.txt
│   ├── Research Papers.txt
│   ├── Hipótesis.txt
│   └── ... (todos los .txt del proyecto)
├── memory/                   # Almacenamiento de sesiones
├── exports/                  # Documentos exportados
└── uploads/                  # Archivos subidos por usuarios
```

### Comando para crear estructura:
```bash
mkdir -p co-creador-cientifico/{knowledge-base,memory,exports,uploads}
```

### Copiar archivos de conocimiento:
```bash
cp -r "Skills-para-Escritura-y-Razonamiento-LLM/1. Selección de Tema/"* co-creador-cientifico/knowledge-base/
cp -r "Skills-para-Escritura-y-Razonamiento-LLM/2. Hipótesis/"* co-creador-cientifico/knowledge-base/
cp -r "Skills-para-Escritura-y-Razonamiento-LLM/3. Escritura/"* co-creador-cientifico/knowledge-base/
```

---

## 3. Configuración de OpenRouter

### 3.1 Obtener API Key
1. Ve a [OpenRouter.ai](https://openrouter.ai)
2. Crea una cuenta o inicia sesión
3. Ve a "Keys" → "Create Key"
4. Copia tu API Key

### 3.2 Crear Credencial en n8n

1. Abre n8n: `http://localhost:5678`
2. Ve a **Settings** → **Credentials**
3. Click **Add Credential**
4. Selecciona **Header Auth**
5. Configura:
   - **Name**: `OpenRouter API`
   - **Header Name**: `Authorization`
   - **Header Value**: `Bearer TU_API_KEY_AQUI`
6. Click **Save**

---

## 4. Importar Workflows

### 4.1 Workflow Principal
1. En n8n, ve a **Workflows**
2. Click **Import from File**
3. Selecciona: `co-creador-cientifico.json`
4. Click **Import**

### 4.2 Selector de Modelos
1. Repite el proceso con: `selector-modelos-openrouter.json`

---

## 5. Configuración Post-Importación

### 5.1 Vincular Credenciales
Después de importar, en cada workflow:

1. Abre el workflow
2. Busca los nodos con icono de advertencia (⚠️)
3. Click en cada nodo → Selecciona tu credencial `OpenRouter API`
4. Guarda el workflow

### 5.2 Configurar Email en OpenAlex
1. Abre el nodo **OpenAlex**
2. Cambia `tu-email@ejemplo.com` por tu email real
3. Esto es cortesía para la API (no envían spam)

---

## 6. Iniciar el Sistema

### Opción A: Usando tu n8n existente
Si ya tienes n8n corriendo, solo activa los workflows:

1. Abre cada workflow
2. Toggle **Active** (esquina superior derecha)

### Opción B: Usando Docker Compose
```bash
cd co-creador-cientifico
docker compose up -d
```

Para incluir Qdrant (memoria vectorial):
```bash
docker compose --profile vectordb up -d
```

---

## 7. Acceder al Sistema

### URL del Chat
```
http://localhost:5678/webhook/co-creador-cientifico/chat
```

### Endpoint de Modelos
```
http://localhost:5678/webhook/modelos-openrouter/modelos-disponibles
```

---

## 8. Uso del Co-Creador

### 8.1 Parámetros Disponibles

#### Modelos (se obtienen dinámicamente)
El sistema obtiene la lista actualizada de OpenRouter. Algunos recomendados:

| Modelo | Costo | Mejor para |
|--------|-------|------------|
| `deepseek/deepseek-chat` | ~$0.14/M | Uso general, muy económico |
| `deepseek/deepseek-r1` | ~$0.55/M | Razonamiento complejo |
| `anthropic/claude-3.5-sonnet` | ~$3/M | Escritura de alta calidad |
| `openai/gpt-4o` | ~$5/M | Versatilidad |
| `meta-llama/llama-3.1-70b-instruct:free` | GRATIS | Pruebas |

#### Paradigmas Epistemológicos
- `critico` - Teoría Crítica (Habermas, Foucault)
- `positivista` - Positivismo (Comte, Popper)
- `hermeneutico` - Hermenéutica (Gadamer, Ricoeur)
- `fenomenologico` - Fenomenología (Husserl, Heidegger)
- `constructivista` - Constructivismo Social (Berger, Luckmann)
- `decolonial` - Pensamiento Decolonial (Quijano, Mignolo)

#### Disciplinas
- `filosofia`
- `sociologia`
- `antropologia`
- `historia`
- `psicologia`
- `cienciaPolitica`
- `comunicacion`

#### Tipos de Output
- `ensayo` - 2000-4000 palabras, argumentativo
- `paper` - 5000-8000 palabras, académico formal
- `columna` - 800-1200 palabras, opinión
- `resena` - 1500-2500 palabras, evaluativo
- `analisis` - 2000-3000 palabras, interpretativo

### 8.2 Ejemplos de Uso

#### Escribir un ensayo:
```
Escribe un ensayo sobre la ética del cuidado desde una perspectiva feminista.
```

#### Investigar un tema:
```
Investiga papers recientes sobre inteligencia artificial y ética.
```

#### Analizar un texto:
```
Analiza este fragmento de Foucault sobre el poder disciplinario: [pegar texto]
```

#### Exportar:
```
Exporta el último documento a LaTeX
```

---

## 9. Sistema de Citas APA 7°

El sistema genera citas automáticamente en formato APA 7° Edición:

### Cita en texto (parafraseo)
```
Según García (2023), la metodología cualitativa...
```

### Cita textual corta (<40 palabras)
```
El autor señala que "la investigación cualitativa requiere reflexividad" (García, 2023, p. 45).
```

### Cita textual larga (≥40 palabras)
```
García (2023) argumenta:
    La investigación cualitativa requiere un proceso constante de reflexividad
    por parte del investigador, quien debe examinar sus propios supuestos y
    cómo estos influyen en la interpretación de los datos. (p. 45)
```

### Referencias
```
García, M. (2023). Metodología de investigación cualitativa. Editorial Académica.
```

---

## 10. Memoria y Persistencia

### Ubicación de datos
- **Sesiones**: `/data/memory/session_[ID].json`
- **Exportaciones**: `/data/exports/documento_[timestamp].[ext]`

### Recuperar contexto
El sistema guarda automáticamente cada conversación. Para referirse a trabajo anterior:
```
¿Qué discutimos sobre Foucault en nuestra última sesión?
```

---

## 11. Solución de Problemas

### Error: "No credentials"
1. Ve al nodo con error
2. Click en el campo de credenciales
3. Selecciona "OpenRouter API"

### Error: "ENOENT: no such file"
Los volúmenes no están montados correctamente:
```bash
# Verificar estructura
ls -la /data/knowledge-base/
ls -la /data/memory/
```

### Error: "Rate limit exceeded"
Algunos modelos gratuitos tienen límites. Soluciones:
1. Esperar unos minutos
2. Cambiar a otro modelo gratuito
3. Usar un modelo de pago económico (DeepSeek)

### El chat no responde
1. Verificar que el workflow está **Active**
2. Revisar logs: `docker logs co-creador-cientifico`
3. Verificar credenciales de OpenRouter

---

## 12. Expansiones Futuras

### Agregar Qdrant (Memoria Vectorial)
```bash
docker compose --profile vectordb up -d
```
Luego configurar embeddings en n8n para búsqueda semántica.

### Agregar Pandoc (Exportación Avanzada)
```bash
docker compose --profile export up -d
```
Permite exportar a DOCX, PDF con LaTeX, EPUB, etc.

### Integrar Telegram Bot
1. Crear bot con @BotFather
2. Obtener token
3. Agregar nodo Telegram Trigger
4. Conectar al flujo existente

---

## 13. APIs Gratuitas Utilizadas

| API | Propósito | Documentación |
|-----|-----------|---------------|
| Semantic Scholar | Papers académicos | [api.semanticscholar.org](https://api.semanticscholar.org) |
| OpenAlex | Metadata académica | [docs.openalex.org](https://docs.openalex.org) |
| arXiv | Preprints | [arxiv.org/help/api](https://arxiv.org/help/api) |
| CrossRef | DOIs y citas | [api.crossref.org](https://api.crossref.org) |
| Wikipedia | Conocimiento general | [mediawiki.org/wiki/API](https://www.mediawiki.org/wiki/API) |
| DuckDuckGo | Búsqueda web | Instant Answers API |

---

## 14. Contacto y Soporte

Este proyecto es local y privado. Para mejoras:
1. Modifica los nodos Code según tus necesidades
2. Agrega nuevos paradigmas/disciplinas en el nodo "Construir Prompt"
3. Personaliza el sistema de citas si usas otro formato

---

**Versión**: 1.0
**Última actualización**: 2025
