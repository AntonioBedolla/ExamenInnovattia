# ExamenInnovattia

![SwiftUI](https://img.shields.io/badge/SwiftUI-17.2-blue) ![Xcode](https://img.shields.io/badge/Xcode-15.2-lightgrey)

## Descripción

Esta aplicación iOS permite explorar productos de la **Fake Store API**, ver sus detalles y gestionar productos favoritos. La app está diseñada para funcionar **offline** y utiliza **MVVM** como patrón de arquitectura junto con **inyección de dependencias** para mayor flexibilidad y mantenibilidad.

---

## Características

- **Listado de categorías de productos**  
  Muestra todas las categorías disponibles y permite navegar a los productos de cada categoría.

- **Listado de productos por categoría**  
  Permite filtrar y explorar productos dentro de cada categoría.

- **Detalle de producto**  
  Muestra información completa: título, precio, descripción, categoría e imagen.

- **Favoritos**  
  - Agregar o eliminar productos como favoritos.  
  - Visualizar todos los productos favoritos en una sección dedicada.  
  - Los favoritos se almacenan localmente y persisten entre sesiones.

- **Offline**  
  Funcionalidad básica de favoritos disponible sin conexión a internet.

- **Inyección de dependencias**  
  Facilita cambiar entre `MockAPIService` y `APIService` real sin modificar la lógica de los viewmodels.

- **Pruebas unitarias**  
  Pruebas de `FavoritesViewModel` que validan agregar, eliminar y persistir productos favoritos.

---

## Tecnologías

- Swift 5.9  
- SwiftUI  
- iOS SDK 17.2  
- Xcode 15.2  
- Arquitectura MVVM  
- Persistencia simple con `LocalStorageService` (UserDefaults)  

---

## Estructura del proyecto

ExamenAITApp/
│
├─ Models/
│ ├─ Product.swift
│ └─ Category.swift
│
├─ Services/
│ ├─ APIService.swift
│ ├─ MockAPIService.swift
│ └─ LocalStorageService.swift
│
├─ ViewModels/
│ ├─ CategoryListViewModel.swift
│ ├─ ProductListViewModel.swift
│ └─ FavoritesViewModel.swift
│
├─ Views/
│ ├─ CategoryListView.swift
│ ├─ ProductListView.swift
│ ├─ ProductDetailView.swift
│ └─ FavoritesView.swift
│
├─ Utils/
│ └─ DependencyContainer.swift
│
├─ ExamenAITApp.swift
└─ Tests/
└─ FavoritesViewModelTests.swift

---

## Uso

1. Clonar el repositorio:

git clone <https://github.com/AntonioBedolla/ExamenInnovattia.git>

2. Abrir ExamenAITApp.xcodeproj con Xcode 15.2.

3. Seleccionar el target ExamenAITApp y correr en simulador iOS 17.2 o dispositivo físico.

4. Cambiar entre MockAPIService y APIService en DependencyContainer.swift según necesites testing o datos reales.