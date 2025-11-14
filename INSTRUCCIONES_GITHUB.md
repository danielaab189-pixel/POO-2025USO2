# INSTRUCCIONES PARA GITHUB

## Resumen del Proyecto

**Proyecto:** Sistema de Gestión de Vehículos con Programación Orientada a Objetos  
**Asignatura:** Programación Orientada a Objetos en Python  
**Tipo:** Actividad Asincrónica  
**Fecha:** Noviembre 2025

## Descripción Breve

Este proyecto implementa un sistema completo de vehículos en Python demostrando los principios fundamentales de la Programación Orientada a Objetos (POO):

- ✅ **Encapsulamiento**: Atributos privados con @property y @setter
- ✅ **Herencia**: Clases Automovil y Motocicleta heredan de Vehiculo
- ✅ **Composición**: Ambas clases contienen objetos Motor
- ✅ **Polimorfismo**: Sobrescritura de métodos en subclases
- ✅ **Métodos de comportamiento**: Simulan acciones reales de vehículos

## Contenido del Repositorio

```
DEBER4-POO-Python/
│
├── DEBER4.py                    # Archivo principal (todas las clases)
├── ejemplos_uso.py              # Ejemplos avanzados e interactivos
├── README.md                    # Documentación completa
├── INSTALACION_Y_USO.md         # Guía de instalación y uso
├── DIAGRAMA_UML.txt             # Diagrama UML del sistema
├── CAPTURA_EJECUCION.png        # Captura de pantalla del programa
├── .gitignore                   # Archivos a ignorar en Git
└── INSTRUCCIONES_GITHUB.md      # Este archivo
```

## Características Principales

### 1. Clase Motor
- Atributos: tipo, potencia
- Métodos: encender_motor(), detener_motor(), __str__()
- Propiedades con @property y @setter

### 2. Clase Vehiculo (Superclase)
- Atributos: marca, modelo, anio
- Métodos: encender(), apagar(), __str__()
- Base para Automovil y Motocicleta

### 3. Clase Automovil
- Hereda de: Vehiculo
- Atributos adicionales: numero_puertas, motor (composición)
- Métodos: abrir_maletero(), tocar_claxon()
- Sobrescribe: __str__()

### 4. Clase Motocicleta
- Hereda de: Vehiculo
- Atributos adicionales: cilindraje, motor (composición)
- Métodos: hacer_caballito(), usar_patada_arranque()
- Sobrescribe: __str__()

## Cómo Usar Este Repositorio

### Paso 1: Clonar el Repositorio
```bash
git clone https://github.com/tuusuario/DEBER4-POO-Python.git
cd DEBER4-POO-Python
```

### Paso 2: Ejecutar el Programa Principal
```bash
python DEBER4.py
```

### Paso 3: Explorar los Ejemplos (Opcional)
```bash
python ejemplos_uso.py
```

## Requisitos Técnicos

- Python 3.7 o superior
- Sin dependencias externas
- Compatible con Windows, macOS y Linux

## Conceptos POO Implementados

| Concepto | Descripción | Ubicación |
|----------|-------------|-----------|
| **Encapsulamiento** | Atributos privados con propiedades | Todas las clases |
| **Herencia** | Automovil y Motocicleta heredan de Vehiculo | Líneas 73, 102 |
| **Composición** | Motor es parte de Automovil y Motocicleta | Líneas 76, 105 |
| **Polimorfismo** | Sobrescritura de __str__() | Líneas 99, 130 |
| **Abstracción** | Métodos que abstraen comportamientos | Todas las clases |

## Salida del Programa

El programa genera output demostrando:

1. **Demostración de Automóviles**
   - Encendido/apagado del vehículo
   - Encendido/apagado del motor
   - Métodos específicos

2. **Demostración de Motocicletas**
   - Encendido/apagado del vehículo
   - Encendido/apagado del motor
   - Métodos específicos

3. **Información de Vehículos**
   - Detalles de 2 automóviles
   - Detalles de 2 motocicletas

## Archivos de Documentación

### README.md
Documentación completa con:
- Descripción detallada de cada clase
- Diagrama UML
- Conceptos POO explicados
- Ejemplos de código

### DIAGRAMA_UML.txt
Visualización ASCII de:
- Relaciones de herencia
- Relaciones de composición
- Atributos y métodos de cada clase

## Commits Recomendados

```bash
# Commit 1: Estructura inicial
git add .
git commit -m "Initial project setup with classes and documentation"

# Commit 2: Si haces mejoras
git commit -m "Add interactive examples menu"

# Commit 3: Si agregas más documentación
git commit -m "Add detailed UML diagram and installation guide"
```

## Mejoras Futuras Posibles

1. Implementar una clase Taller para servicios
2. Agregar clases para Camión y Autobús
3. Sistema de registro de viajes
4. Persistencia en base de datos
5. Interfaz gráfica con Tkinter
6. Tests unitarios con pytest

## Criterios de Evaluación Cumplidos

- ✅ Superclase Vehiculo con atributos privados y @property
- ✅ Clase Automovil con herencia y composición
- ✅ Clase Motocicleta con herencia y composición  
- ✅ Clase Motor con encapsulamiento
- ✅ Métodos de comportamiento en todas las clases
- ✅ Sobrescritura de __str__() con super()
- ✅ Programa principal demostrativo
- ✅ Diagrama UML incluido
- ✅ Documentación completa
- ✅ Captura de pantalla de ejecución

## Licencia

Este proyecto es de código abierto para fines educativos.
MIT License - Libre para usar, modificar y distribuir.

## Contacto

- **Autor:** [Tu Nombre]
- **Correo:** [Tu Correo]
- **Institución:** [Tu Institución]

## Agradecimientos

Gracias al profesor/a y compañeros por el apoyo durante esta actividad.

---

## Notas Adicionales

- El código sigue las convenciones PEP 8
- Todos los métodos están documentados
- El programa es extensible para agregar más tipos de vehículos
- Se puede usar como base para proyectos más complejos

**Última actualización:** Noviembre 2025

---

**¿Encontraste un error?** ¡Abre un issue en GitHub!
**¿Tienes mejoras?** ¡Haz un pull request!
