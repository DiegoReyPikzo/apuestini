# Juego de la Suerte — Servlet + JSP

## Estructura del proyecto
```
juego-suerte/
├── pom.xml
└── src/main/
    ├── java/com/practica/juego/ApostarServlet.java
    └── webapp/
        ├── index.jsp
        ├── resultado.jsp
        └── WEB-INF/web.xml
```

## Cómo abrirlo en IntelliJ IDEA

1. **File → Open** y selecciona la carpeta `juego-suerte` (la que tiene el `pom.xml`).
   IntelliJ detecta que es un proyecto Maven y descarga las dependencias solo.
2. Configura un servidor Tomcat (si no lo tienes):
   - **Run → Edit Configurations → + → Tomcat Server → Local**
   - En "Application server" apunta a tu instalación de Tomcat (descárgalo de
     https://tomcat.apache.org si no lo tienes).
3. En la pestaña **Deployment** de esa misma configuración, agrega el artefacto
   `juego-suerte:war exploded`.
4. Dale **Run** ▶️. Se abrirá el navegador en algo como:
   `http://localhost:8080/juego-suerte/`

## Cómo funciona

- `index.jsp` tiene el botón **Apostar**, que manda un `POST` a `/apostar`.
- `ApostarServlet` genera un número del 1 al 12:
  - **7 o 12** → `sendRedirect` a `/resultado?estado=ganador` (cambia la URL).
  - **3 o 10** → `sendRedirect` a `/resultado?estado=perdedor` (cambia la URL).
  - **cualquier otro número** → `setAttribute("mensaje", "Vuelve a intentar")`
    y `forward` de vuelta a `index.jsp` (la URL NO cambia).
- `resultado.jsp` es una sola pantalla que cambia su contenido (colores, texto)
  según el parámetro `estado` que viene en la URL — así cumple el requisito de
  "la pantalla de ganador y perdedor es la misma".

## Subirlo a un repositorio Git (obligatorio según tu tarea)

Desde la terminal, dentro de la carpeta `juego-suerte`:

```bash
git init
git add .
git commit -m "Servlet juego de la suerte - U3 A2"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/TU-REPO.git
git push -u origin main
```

Luego entregas el **link del repositorio**, no un archivo comprimido.

> Tip: agrega un `.gitignore` para no subir la carpeta `target/` que genera Maven
> (te dejo uno abajo, cópialo a un archivo `.gitignore` en la raíz):
> ```
> target/
> .idea/
> *.iml
> ```
