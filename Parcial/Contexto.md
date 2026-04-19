Contexto del Proyecto
Una pequeña empresa distribuidora requiere un sistema web interno para gestionar su inventario de
productos. El sistema debe permitir registrar productos, consultar existencias, registrar entradas y
salidas de mercadería, y generar reportes básicos. El gerente de la empresa solicita explícitamente que
la interfaz sea consistente en todas las pantallas, que los módulos de gestión sean independientes entre
sí (para poder desactivar alguno sin afectar al resto) y que el sistema maneje distintas perspectivas
según si el usuario es bodeguero, supervisor o gerente.
2. Objetivos del Proyecto
• Diseñar una MasterPage empresarial que incluya identidad corporativa, menú lateral y barra de
acceso rápido.
• Implementar WebParts para: Catálogo de Productos, Registro de Movimientos, Alertas de
Stock Mínimo y Reporte de Inventario.
• Gestionar Views para los roles: Bodeguero (solo registro de movimientos), Supervisor (registro
+ reportes) y Gerente (acceso completo).
• Utilizar ViewState para mantener filtros de búsqueda y datos de formularios entre postbacks.
• Aplicar validaciones de formulario con controles de validación de ASP.NET.
• Documentar el diseño modular del sistema y la justificación de uso de cada tecnología.
3. Indicaciones Técnicas
• El proyecto debe crearse en Visual Studio como ASP.NET WebForms Application.
• La MasterPage debe definir el layout principal con menú lateral de navegación y header con
nombre de usuario activo.
• Cada WebPart (control .ascx) debe funcionar de manera independiente y ser incluido en las
páginas que correspondan.
• Las Views se implementarán con controles MultiView/View para mostrar distintas secciones dentro
de una misma página según el rol.
• Incluir mínimo 5 páginas .aspx que usen la MasterPage.
• Los datos pueden ser simulados mediante listas o estructuras en memoria.
• El formulario de registro de productos debe utilizar controles de validación
(RequiredFieldValidator, RangeValidator).