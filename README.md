# Examen Técnico Rails - Pokédex API

---

## Producto a Desarrollar

Una **API REST** para que usuarios puedan gestionar su colección personal de Pokémon.

---

## Historia de Usuario

Como **entrenador Pokémon**, quiero poder:
- Buscar información de cualquier Pokémon
- Guardar mis Pokémon favoritos en mi colección
- Darles apodos personalizados a mis Pokémon
- Calificar y dejar opiniones sobre ellos
- Ver estadísticas de mi colección

---

## Funcionalidades Requeridas

### 1. Búsqueda de Pokémon

**Como usuario quiero:**
- Buscar información de cualquier Pokémon por nombre o número
- Ver: nombre, tipo, altura, peso e imagen del Pokémon
- Esta información debe venir de una fuente externa (no la guardamos)

**Ejemplo:**
- Busco "pikachu" → obtengo sus datos
- Busco "25" → obtengo los datos de Pikachu

---

### 2. Colección Personal

**Como usuario quiero:**

**Agregar a favoritos:**
- Poder guardar un Pokémon en mi colección personal
- Al guardarlo, se debe registrar la fecha en que lo agregué
- Puedo ponerle un apodo personalizado (opcional)

**Ver mi colección:**
- Ver todos mis Pokémon guardados
- Filtrar por tipo (fuego, agua, eléctrico, etc.)
- Ver cuáles agregué recientemente

**Editar:**
- Cambiar el apodo de un Pokémon
- Actualizar cualquier información

**Eliminar:**
- Quitar un Pokémon de mi colección
- Al eliminarlo, se borran todas sus calificaciones

**Ver los mejor valorados:**
- Ver mi top 10 de Pokémon con mejor calificación

---

### 3. Sistema de Calificaciones

**Como usuario quiero:**

**Calificar:**
- Dar una calificación de 1 a 10 a cada Pokémon en mi colección
- Dejar un comentario explicando mi calificación (opcional)
- Poner mi nombre como "entrenador"

**Ver calificaciones:**
- Ver todas las calificaciones de un Pokémon
- Ver el promedio de calificación de cada Pokémon
- El promedio se actualiza automáticamente cuando agrego/edito/elimino una calificación

**Editar calificaciones:**
- Modificar mi calificación o comentario
- Eliminar una calificación que hice

**Restricciones:**
- La calificación debe estar entre 1 y 10
- No puedo calificar un Pokémon que no está en mi colección

---

### 4. Estadísticas

**Como usuario quiero ver:**
- Cuántos Pokémon tengo en mi colección
- Cuántas calificaciones he hecho en total
- El promedio general de calificación
- Cuál es el tipo de Pokémon que más tengo guardado
- Cuántos Pokémon he agregado recientemente
- Cuál es mi Pokémon mejor calificado

---

## 🌐 Fuente de Datos Externa

Debes usar la **PokéAPI** para obtener información de Pokémon:

- **URL:** https://pokeapi.co/api/v2
- **Documentación:** https://pokeapi.co/docs/v2
- **Gratuita:** No requiere registro ni API key

**Ejemplos de uso:**
```
https://pokeapi.co/api/v2/pokemon/pikachu
https://pokeapi.co/api/v2/pokemon/25
```

---

## Reglas de Negocio

### Pokémon Favoritos:
- Un mismo Pokémon puede estar solo UNA vez en mi colección
- Cada Pokémon debe tener: nombre, tipo y fecha de captura
- El apodo es opcional
- Se debe poder identificar qué Pokémon es mediante su ID de PokéAPI

### Calificaciones:
- La calificación debe ser un número del 1 al 10
- El comentario debe tener al menos 10 caracteres si se incluye
- El nombre del entrenador debe tener al menos 3 caracteres
- Cada Pokémon puede tener múltiples calificaciones
- El promedio de calificación se calcula automáticamente

### Filtros:
- Poder filtrar Pokémon por tipo (fuego, agua, etc.)
- Poder ver solo los mejor calificados (8.0 o más)
- Poder ver los agregados recientemente (últimos 10)

---

## ✅ Criterios de Aceptación

Tu solución debe:

1. ✅ Permitir buscar Pokémon desde la PokéAPI
2. ✅ Guardar Pokémon favoritos en base de datos
3. ✅ Gestionar apodos personalizados
4. ✅ Sistema de calificaciones funcional
5. ✅ Calcular promedios automáticamente
6. ✅ Mostrar estadísticas de la colección
7. ✅ Todas las operaciones CRUD funcionando
8. ✅ Validaciones de datos correctas
9. ✅ Tests que demuestren que funciona
10. ✅ Código siguiendo convenciones de Rails

---

## Evaluación

| Criterio | Peso |
|----------|------|
| Funcionalidad completa | 40% |
| Calidad del código | 30% |
| Tests | 20% |
| Validaciones y reglas de negocio | 10% |

**Puntaje mínimo:** 60%

---

## Entregables

1. Código fuente completo
2. Tests pasando
3. README con:
   - Instrucciones de instalación
   - Cómo ejecutar
   - Ejemplos de uso de los endpoints

---

## Recursos Permitidos

✅ Documentación oficial de Rails  
✅ Documentación de PokéAPI  
✅ Stack Overflow  
✅ Google / buscadores  

---

## Tecnologías Requeridas

- Ruby on Rails (modo API)
- Base de datos (SQLite, PostgreSQL o MySQL)
- RSpec para testing
- Gema para consumir APIs HTTP

---

**¡Demuestra lo que sabes! 🚀**