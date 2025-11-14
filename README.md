# README.md - Sistema de Vehículos con POO en Python

## 📋 Descripción del Programa

Este programa implementa un sistema orientado a objetos (POO) en Python que demuestra los principios fundamentales de:

- **Encapsulamiento**: Uso de atributos privados (`_atributo`) con propiedades (`@property`) y setters (`@setter`)
- **Herencia**: Las clases `Automovil` y `Motocicleta` heredan de la clase base `Vehiculo`
- **Composición**: Tanto `Automovil` como `Motocicleta` contienen objetos de la clase `Motor`
- **Métodos de Comportamiento**: Cada clase implementa métodos que simulan acciones reales
- **Sobrescritura de Métodos**: Implementación de `__str__()` para representación personalizada de objetos

## 🏗️ Estructura del Programa

### Clases Implementadas

#### 1. Clase Motor (Composición)
Representa el motor de un vehículo.

**Atributos privados:**
- `_tipo`: Tipo de combustible (Gasolina, Diesel, Eléctrico)
- `_potencia`: Potencia en HP

**Métodos:**
- `encender_motor()`: Enciende el motor
- `detener_motor()`: Detiene el motor
- `__str__()`: Retorna información del motor

#### 2. Clase Vehiculo (Superclase)
Clase base que define las características comunes de todos los vehículos.

**Atributos privados:**
- `_marca`: Marca del vehículo
- `_modelo`: Modelo del vehículo
- `_anio`: Año de fabricación

**Métodos:**
- `encender()`: Enciende el vehículo
- `apagar()`: Apaga el vehículo
- `__str__()`: Retorna información del vehículo

#### 3. Clase Automovil (Hereda de Vehiculo)
Representa un automóvil con características adicionales.

**Atributos adicionales:**
- `numero_puertas`: Número de puertas
- `motor`: Objeto Motor (Composición)

**Métodos adicionales:**
- `abrir_maletero()`: Abre el maletero
- `tocar_claxon()`: Toca el claxon
- `__str__()`: Sobrescribe el método de la superclase usando `super()`

#### 4. Clase Motocicleta (Hereda de Vehiculo)
Representa una motocicleta con características específicas.

**Atributos adicionales:**
- `cilindraje`: Cilindraje del motor en cc
- `motor`: Objeto Motor (Composición)

**Métodos adicionales:**
- `hacer_caballito()`: La motocicleta hace un caballito
- `usar_patada_arranque()`: Usa la patada de arranque
- `__str__()`: Sobrescribe el método de la superclase usando `super()`

## 📊 Diagrama UML

```
┌─────────────────────────────┐
│         Motor               │
├─────────────────────────────┤
│ - tipo: str                 │
│ - potencia: int             │
├─────────────────────────────┤
│ + encender_motor()          │
│ + detener_motor()           │
│ + __str__(): str            │
└─────────────────────────────┘
          △
          │ Composición
          │ (es usado por)
          │
    ┌─────┴──────────────┐
    │                    │
┌────────────────────┐  ┌────────────────────┐
│    Automovil       │  │   Motocicleta      │
└────────────────────┘  └────────────────────┘
    △                       △
    │ Herencia              │ Herencia
    │                       │
    └───────────┬───────────┘
                │
        ┌───────────────────┐
        │    Vehiculo       │
        ├───────────────────┤
        │ - marca: str      │
        │ - modelo: str     │
        │ - anio: int       │
        ├───────────────────┤
        │ + encender()      │
        │ + apagar()        │
        │ + __str__(): str  │
        └───────────────────┘

AUTOMOVIL (extiende Vehiculo):
  - numero_puertas: int
  - motor: Motor
  + abrir_maletero()
  + tocar_claxon()
  + __str__(): str

MOTOCICLETA (extiende Vehiculo):
  - cilindraje: int
  - motor: Motor
  + hacer_caballito()
  + usar_patada_arranque()
  + __str__(): str
```

## 🚀 Características Principales

### Encapsulamiento
```python
@property
def marca(self):
    return self._marca

@marca.setter
def marca(self, value):
    self._marca = value
```

### Herencia
```python
class Automovil(Vehiculo):
    def __init__(self, marca, modelo, anio, numero_puertas, motor):
        super().__init__(marca, modelo, anio)
```

### Composición
```python
class Automovil(Vehiculo):
    def __init__(self, ..., motor):
        ...
        self.motor = motor  # Composición
```

### Sobrescritura de __str__()
```python
def __str__(self):
    return f"{super().__str__()}, Numero de Puertas={self._numero_puertas}\n{self.motor}"
```

## 📝 Ejemplo de Ejecución

El programa crea:
- 2 Automóviles (Toyota Corolla, Honda Civic)
- 2 Motocicletas (Yamaha MT-07, Kawasaki Ninja)

Para cada vehículo demuestra:
1. Encendido del vehículo
2. Encendido del motor
3. Métodos específicos del vehículo
4. Detención del motor
5. Apagado del vehículo

Finalmente imprime la información completa de todos los vehículos.

## 💡 Conceptos POO Implementados

| Concepto | Implementación |
|----------|-----------------|
| **Encapsulamiento** | Atributos privados (_) con @property y @setter |
| **Herencia** | Vehiculo como superclase, Automovil y Motocicleta como subclases |
| **Composición** | Motor como parte de Automovil y Motocicleta |
| **Polimorfismo** | Sobrescritura de __str__() en cada clase |
| **Abstracción** | Métodos que abstraen comportamientos reales |

## 📂 Archivos del Proyecto

- `DEBER4.py`: Archivo principal con todas las clases implementadas
- `README.md`: Este archivo con documentación completa

## ✅ Requisitos Cumplidos

- ✅ Superclase Vehiculo con atributos privados y propiedades
- ✅ Clase Automovil con herencia y composición
- ✅ Clase Motocicleta con herencia y composición
- ✅ Clase Motor con encapsulamiento
- ✅ Métodos de comportamiento en todas las clases
- ✅ Sobrescritura de __str__() con super()
- ✅ Programa principal con múltiples objetos
- ✅ Ejecución demostrativa del funcionamiento
- ✅ Diagrama UML
- ✅ Documentación completa

---

**Autor:** Estudiante de POO en Python  
**Fecha:** Noviembre 2025  
**Objetivo:** Actividad Asincrónica - Sistemas POO
