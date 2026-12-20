# 💰 Simulador de Plazos Fijos

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-ED8B00?style=for-the-badge)
![Servlets](https://img.shields.io/badge/Servlets-ED8B00?style=for-the-badge)
![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![Tomcat](https://img.shields.io/badge/Apache_Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

## 📖 Descripción del proyecto

Aplicación web desarrollada en Java con JSP y Servlets,
destinada a simular y comparar inversiones a plazo fijo
entre diferentes entidades bancarias.

El sistema calcula los rendimientos a partir de las tasas
nominales anuales (TNA) ingresadas por el usuario, comparando
distintas modalidades de reinversión durante un año.

Proyecto académico desarrollado en el marco de la materia
Programación IV de la Tecnicatura Universitaria en
Programación de la UTN FRGP.

---

## ⚙️ Funcionalidades principales

### Ingreso de datos

- Ingreso de la TNA de los últimos tres años.
- Comparación entre Banco Provincia, Banco Nación y Banco Hipotecario.
- Ingreso personalizado del capital inicial.
- Validación de campos obligatorios y valores numéricos.
- Restricción de tasas negativas y montos inválidos desde el formulario.

### Cálculo de rendimientos

- Cálculo de la TNA promedio de cada banco.
- Simulación de inversión anual.
- Reinversión mensual durante 12 períodos.
- Reinversión trimestral durante 4 períodos.
- Aplicación de interés compuesto.
- Cálculo de ganancias y capital final.

### Análisis comparativo

- Tabla comparativa de rendimientos.
- Identificación del banco más rentable según la simulación.
- Identificación de la modalidad de inversión más rentable.
- Visualización de la mejor TNA promedio.
- Resumen del capital inicial, ganancia total y monto final.

---

## 📐 Lógica de cálculo

El sistema calcula la TNA promedio de cada entidad bancaria:

    TNA promedio = (TNA1 + TNA2 + TNA3) / 3

Para las modalidades con reinversión se aplica el interés compuesto:

    Capital final = Capital inicial × (1 + r / n)^n

Donde:

- r: TNA promedio expresada como decimal.
- n: Cantidad de períodos de reinversión durante el año.

| Modalidad | Períodos |
|---|---|
| Mensual | 12 |
| Trimestral | 4 |
| Anual | 1 |

La ganancia se obtiene mediante:

    Ganancia = Capital final - Capital inicial

---

## 💻 Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Java 21 | Lenguaje de programación |
| JSP | Interfaz web y presentación de resultados |
| Servlets | Procesamiento de solicitudes HTTP |
| HTML | Estructura de formularios |
| Bootstrap 5 | Diseño visual |
| Apache Tomcat | Servidor de aplicaciones |
| Eclipse | Entorno de desarrollo |

---

## 📸 Capturas del sistema

### Formulario de inversión

![Formulario de inversión](capturas/formulario.webp)

### Análisis comparativo y resultados

![Resultados de la simulación](capturas/resultados.webp)

---

## 📂 Estructura del proyecto

| Archivo | Responsabilidad |
|---|---|
| Banco.java | Entidad bancaria y lógica de cálculo de rendimientos |
| ServletCalcular.java | Recepción y procesamiento de los datos |
| CalculoPlazoFijo.jsp | Formulario de ingreso de tasas y capital |
| AnalisisRendimientos.jsp | Comparación y presentación de resultados |
| capturas | Imágenes del funcionamiento del sistema |

---

## 🔄 Flujo de funcionamiento

1. El usuario ingresa las tasas y el capital inicial.
2. El formulario envía los datos mediante una solicitud POST.
3. El servlet recibe los parámetros y crea las entidades Banco.
4. Cada entidad calcula su TNA promedio y los rendimientos.
5. Los resultados se almacenan en un ArrayList.
6. El servlet envía la información a la página JSP de análisis.
7. Se comparan los resultados y se muestra la alternativa más rentable.

---

## 🚀 Instalación y ejecución

### Requisitos

- Java JDK 21.
- Eclipse IDE con herramientas de desarrollo web.
- Apache Tomcat compatible con javax.servlet.
- Conexión a Internet para cargar Bootstrap mediante CDN.

### Pasos de instalación

1. Clonar o descargar el repositorio.
2. Importar el proyecto en Eclipse.
3. Configurar el servidor Apache Tomcat.
4. Verificar la configuración del JDK.
5. Abrir el archivo CalculoPlazoFijo.jsp.
6. Ejecutar mediante Run As > Run on Server.
7. Completar el formulario y realizar la simulación.

El proyecto no requiere una base de datos ni credenciales
de acceso.

---

## 👨‍💻 Desarrollador

**Albano Suárez**

- GitHub: [@albazeraw](https://github.com/albazeraw)
- Universidad Tecnológica Nacional - FRGP.
- Tecnicatura Universitaria en Programación.

---

## 📄 Contexto académico

Proyecto desarrollado con fines educativos en el marco
de la materia Programación IV de la Universidad
Tecnológica Nacional.

Los resultados corresponden a simulaciones matemáticas
basadas en las tasas ingresadas por el usuario.
No se consultan tasas bancarias en tiempo real ni se
proporciona asesoramiento financiero.
