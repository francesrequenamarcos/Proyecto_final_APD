# Consumo y Producción de Energía en España (CCAA)

Trabajo final de la asignatura Adquisición y Preparación de Datos. Trabajo hecho por Marcos Francés Requena, Irene Robles Cano, Luna Camacho Boluda y Alejandro Conesa Mas.

## Descripción del Proyecto

Este proyecto analiza el consumo y producción de energía en las Comunidades Autónomas (CCAA) de España. Incluye la adquisición de datos, preparación y limpieza, transformación ETL, diseño de un almacén de datos, enriquecimiento semántico con RDF y Wikidata, y visualizaciones interactivas.

El objetivo es proporcionar insights sobre patrones de consumo energético, clasificar comunidades según eficiencia energética y enriquecer los datos con información externa para un análisis más completo.

## Tecnologías Utilizadas

- **Lenguaje de Programación**: Python
- **Bibliotecas de Python**:
  - `pandas`: Manipulación y análisis de datos
  - `rdflib`: Trabajo con datos RDF y ontologías
  - `folium`: Creación de mapas interactivos
  - `matplotlib`: Generación de gráficos
  - `SPARQLWrapper`: Consultas SPARQL a Wikidata
- **ETL**: Pentaho Data Integration (PDI)
- **Base de Datos**: MySQL (para el almacén de datos)
- **Herramientas de Diseño**: MySQL Workbench, Visio
- **Entornos**: Jupyter Notebook para análisis y visualizaciones

## Estructura del Proyecto

```
consumo_produccion_energia_apd/
├── README.md                          
├── datos_obtenidos/                   # Datos en formato CSV
│   ├── agua_caliente_consumo.csv
│   ├── calefaccion_consumo.csv
│   ├── CCAA_capital.csv
│   ├── CCAA_consumo_tipo.csv
│   ├── CCAA_generacion_electrica.csv
│   ├── CCAA_pobla_capital.csv
│   ├── CCAA_produccion_renovable.csv
│   ├── cocina_consumo.csv
│   ├── consumo_residencia_total.csv
│   ├── generacion_ccaa.csv
│   ├── iluminacion_electrodomestico_consumo.csv
│   ├── no_renovable_ccaa.csv
│   ├── otros_usos_consumo.csv
│   ├── poblaciones_energia.csv
│   ├── provincia,comunidad_autonoma.csv
│   ├── refrigeracion_consumo.csv
│   └── total_consumida_CCAA.csv
├── diseno_almacen_datos/              # Diseño del almacén de datos
│   ├── Diag_Conceptual.vsdx          # Diagrama conceptual (Visio)
│   ├── Diseno_Conceptual.mwb         # Diseño conceptual (MySQL Workbench)
│   └── Diseno_Fisico.sql             # Script SQL para crear el esquema
├── enriquecimiento_datos_&_visualizaciones/  # Análisis y visualizaciones
│   ├── requirements.txt              # Dependencias de Python
│   ├── transformaciones_rdf.ipynb    # Enriquecimiento semántico con RDF
│   └── visualizaciones.ipynb         # Mapas y gráficos interactivos
└── pentaho/                          # Transformaciones ETL con Pentaho
    ├── jobs/                         # Jobs de Pentaho
    │   ├── job_consumo.kjb
    │   └── job_generacion.kjb
    └── transformaciones/             # Transformaciones individuales
        ├── CCAA_pobla_capital.ktr
        ├── consumoEnergia_ccaa.ktr
        ├── consumoResidenciales.ktr
        ├── generacionElectrica_ccca.ktr
        ├── ratio.ktr
        └── renovableProduccionCCAA.ktr
```

## Instalación y Configuración

### Prerrequisitos

- Python 3.8 o superior
- MySQL Server
- Pentaho Data Integration (PDI)
- Git (para clonar el repositorio)

### Instalación de Dependencias

1. Clona el repositorio:
   ```bash
   git clone https://github.com/alejandro-conesa/consumo_produccion_energia_apd.git
   cd consumo_produccion_energia_apd
   ```

2. Instala las dependencias de Python:
   ```bash
   cd enriquecimiento_datos_&_visualizaciones
   pip install -r requirements.txt
   ```

3. Configura la base de datos:
   - Ejecuta el script `diseno_almacen_datos/Diseno_Fisico.sql` en MySQL para crear el esquema del almacén de datos.

4. Instala Pentaho Data Integration si deseas ejecutar las transformaciones ETL.

## Uso

### ETL con Pentaho

1. Abre Pentaho Data Integration (Spoon).
2. Carga los jobs desde `pentaho/jobs/` o las transformaciones desde `pentaho/transformaciones/`.
3. Configura las conexiones a las bases de datos según sea necesario.
4. Ejecuta los jobs para procesar los datos.

### Análisis y Visualizaciones

1. Navega al directorio `enriquecimiento_datos_&_visualizaciones/`.
2. Abre los notebooks en Jupyter:
   ```bash
   jupyter notebook
   ```
3. Ejecuta `transformaciones_rdf.ipynb` para enriquecer los datos con RDF y Wikidata.
4. Ejecuta `visualizaciones.ipynb` para generar mapas y gráficos interactivos.

### Mapa Interactivo

El notebook `visualizaciones.ipynb` genera un mapa de España con círculos coloreados según la clasificación energética de cada Comunidad Autónoma:
- Verde: Eficiente (ratio < 0.35)
- Naranja: Regular (0.35 < ratio ≤ 0.55)
- Rojo: Desperdicio (ratio > 0.55)
- Gris: Datos faltantes

El mapa se guarda como `mapa_capitales_clasificacion_energia_con_ratios_leyenda.html`.

## Almacén de Datos

El diseño del almacén de datos sigue un esquema en estrella con las siguientes tablas principales:

- **Dimensiones**:
  - `uso_d`: Tipos de uso de energía
  - `region_d`: Información geográfica (comunidad autónoma, provincia, municipio)
  - `intervalo_temporal_d`: Períodos temporales
  - `actividad_d`: Tipos de actividad energética

- **Hechos**:
  - `consumo_energia_residencial_h`: Consumo residencial de energía
  - `energia_region_h`: Generación y consumo por región

## Enriquecimiento Semántico

El notebook `transformaciones_rdf.ipynb` convierte los datos CSV a formato RDF y los enriquece con información de Wikidata, incluyendo:
- Banderas de las comunidades autónomas
- Capitales oficiales
- Enlaces a entidades Wikidata

Los datos se serializan en formato Turtle para interoperabilidad semántica.

## Licencia

Este proyecto es de uso académico y no tiene una licencia específica asignada.


