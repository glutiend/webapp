// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

const String ppEs = r'''
## Política de Privacidad de GlutiEnd

**Versión:** 2.0
**Fecha de entrada en vigor:** 23 de diciembre de 2026
**Fecha de última actualización:** 23 de diciembre de 2026

---

La presente Política de Privacidad describe las modalidades de tratamiento de los datos personales efectuado a través de la aplicación móvil y web **GlutiEnd**, desarrollada en cumplimiento del **Reglamento (UE) 2016/679 (RGPD)**, del **Código italiano en materia de protección de datos personales (D.Lgs. 196/2003, modificado por el D.Lgs. 101/2018)** y de las resoluciones aplicables de la Autoridad italiana de protección de datos (Garante) y del Comité Europeo de Protección de Datos (CEPD/EDPB).

---

# Finalidad de la aplicación

GlutiEnd es una aplicación que permite a los usuarios consultar información relativa a productos alimenticios mediante el escaneo de códigos de barras, con especial atención a las necesidades de las personas con celiaquía o intolerancia a la lactosa.

La aplicación permite además configurar preferencias alimentarias específicas, recibir indicaciones basadas en filtros informativos preestablecidos, descargar catálogos locales para su uso sin conexión, participar en la comunidad interna compartiendo reportes sobre los productos y, para los usuarios autenticados, contribuir a la base de datos pública colaborativa **Open Food Facts** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

**Fuentes de datos y licencias de Open Food Facts**

GlutiEnd consulta los datos de productos alimenticios y permite enviar nuevas contribuciones al proyecto **Open Food Facts**, asociación francesa sin ánimo de lucro (*Loi 1901*), que pone a disposición sus contenidos bajo tres licencias abiertas distintas:

* **Open Database License (ODbL 1.0)** para la base de datos en su conjunto (con obligaciones de atribución y compartir igual, *Share-Alike*);
* **Database Contents License (DbCL 1.0)** para los contenidos textuales y estructurados individuales de la base de datos;
* **Creative Commons Attribution-ShareAlike 3.0 (CC BY-SA 3.0)** para las fotografías de los productos enviadas por los colaboradores.

**Importante – Limitación de responsabilidad**

La información proporcionada por GlutiEnd tiene fines exclusivamente informativos y de apoyo al usuario.

La aplicación **no constituye un producto sanitario**, **no ofrece asesoramiento médico**, **no tiene valor diagnóstico ni terapéutico** y **no produce efectos ni evaluaciones con validez legal**.

La información mostrada no sustituye en ningún caso:

* el criterio de un médico o de otro profesional sanitario cualificado;
* la consulta de las etiquetas oficiales de los productos alimenticios;
* la información proporcionada directamente por el fabricante.

Las valoraciones generadas por la aplicación se basan únicamente en los datos disponibles en la base de datos (procedentes de Open Food Facts y de los reportes de la comunidad) y en la configuración elegida por el usuario, y podrían no reflejar cambios en la composición de los productos, actualizaciones de recetas por parte de los fabricantes, errores de introducción colaborativa o información no disponible.

El usuario está siempre obligado a verificar de forma autónoma la composición y el etiquetado de los productos antes de su consumo.

---

# 1. Responsable del Tratamiento

El Responsable del Tratamiento de los datos personales es:

**Emanuele Ciotola**

Correo electrónico:
**supporto-glutiend@googlegroups.com**

Para cualquier solicitud relativa al tratamiento de los datos personales o al ejercicio de los derechos previstos por el RGPD y la normativa italiana de privacidad, es posible contactar con el Responsable en la dirección indicada.

---

# 2. Tipos de datos tratados

La aplicación trata exclusivamente los datos necesarios para su funcionamiento, la seguridad técnica y la prestación de las funcionalidades ofrecidas, conforme al principio de minimización de datos (art. 5, apdo. 1, letra c del RGPD).

## 2.1 Usuarios anónimos

Cuando GlutiEnd se utiliza sin iniciar sesión, los datos personales del usuario y las preferencias configuradas permanecen exclusivamente en el dispositivo y se almacenan localmente mediante **SharedPreferences** (o *LocalStorage* en Web).

Entre ellos se incluyen:

* historial de escaneos;
* ajustes de la aplicación y preferencia del catálogo sin conexión;
* preferencias relativas a las funcionalidades alimentarias y sanitarias seleccionadas por el usuario.

Dichos datos personales **no se transmiten a los servidores del Responsable**.

Los usuarios anónimos **no pueden** enviar nuevos productos ni subir fotografías a Open Food Facts a través de la aplicación; únicamente pueden consultar productos, utilizar las funciones locales/offline y consultar, enviar o votar reportes textuales internos en la comunidad (asociados únicamente al `uid` técnico de sesión anónima en Cloud Firestore y sujetos a medidas técnicas de protección antispam).

Los reportes publicados en la comunidad pueden contener exclusivamente:

* información relativa al alimento o producto reportado;
* notas eventuales introducidas por el usuario;
* el motivo del reporte.

La identidad del usuario que realiza el reporte, incluidos **nombre, apellidos, correo electrónico u otros datos identificativos**, **nunca se hace pública ni se asocia visiblemente al reporte bajo ninguna circunstancia**.

Los reportes realizados por otros usuarios también pueden ser consultados por los usuarios de la aplicación con independencia de su autenticación.

---

## 2.2 Usuarios autenticados

El usuario puede autenticarse mediante **Firebase Authentication** utilizando una cuenta de:

* Google;
* Facebook.

Tras la autenticación, se obtienen del proveedor los datos necesarios para identificar al usuario, que pueden incluir:

* nombre;
* apellidos;
* dirección de correo electrónico;
* número de teléfono, cuando esté disponible o asociado al perfil utilizado para la autenticación.

A dicha información se le asocia un identificador único de usuario (**User ID / `uid`**).

GlutiEnd no accede a las credenciales de autenticación del usuario, tales como contraseñas o instrumentos equivalentes, ni trata dicha información.

Solo los usuarios autenticados pueden utilizar la sincronización en la nube entre varios dispositivos, la gestión de cuenta y la función de contribución de nuevos productos y fotografías hacia Open Food Facts.

---

## 2.3 Datos almacenados en la base de datos en la nube

Para los usuarios autenticados, se almacenan en **Cloud Firestore**, asociados al identificador del usuario (`uid`):

* historial de escaneos;
* lista de reportes enviados;
* votos emitidos sobre los reportes de la comunidad y metadatos técnicos mínimos necesarios para el funcionamiento de las reglas de seguridad y las medidas antispam;
* ajustes relativos a las preferencias alimentarias:
  * Aviso de Aditivos;
  * Filtro Estricto de Contaminación Cruzada;
  * Intolerancia a la Lactosa;
  * eventuales ajustes relativos a los avisos sobre contaminaciones;
* preferencia relativa al *tier* de la base de datos sin conexión seleccionada (cuando esté sincronizada en la cuenta);
* idioma seleccionado;
* tema gráfico elegido;
* referencias técnicas relativas a la aceptación de la versión vigente de los documentos legales (Términos y Política de Privacidad).

Los datos identificativos obtenidos mediante la autenticación (nombre, apellidos, correo electrónico y, en su caso, número de teléfono disponible) se utilizan exclusivamente para:

* permitir la gestión de la cuenta;
* asociar correctamente los datos del usuario a su perfil;
* verificar la identidad y los permisos del usuario al acceder a los servicios en la nube y a las contribuciones;
* prestar las funcionalidades reservadas a los usuarios autenticados.

---

## 2.4 Cookies y Tecnologías de Almacenamiento Local

GlutiEnd (tanto en la versión Web App como en la aplicación Móvil) no utiliza cookies de perfilado, herramientas de seguimiento publicitario ni sistemas de analítica de terceros gestionados por el Responsable.

La aplicación utiliza exclusivamente tecnologías de almacenamiento local estrictamente necesarias (como *SharedPreferences* en dispositivos móviles y *LocalStorage / cookies técnicas* en navegador) con el único fin de:

* mantener activa de forma segura la sesión del usuario mediante Firebase Authentication;
* almacenar localmente las preferencias del usuario (p. ej., idioma, tema gráfico, tier sin conexión) y la confirmación de aceptación de la versión vigente de los documentos legales.

Al tratarse exclusivamente de herramientas técnicas indispensables para la prestación del servicio solicitado por el usuario, conforme a la Directiva ePrivacy, al art. 122 del D.Lgs. 196/2003 y a las resoluciones del Garante italiano de protección de datos, no se requiere el consentimiento previo del usuario para su uso. Se informa al usuario de su existencia mediante la presente Política de Privacidad, sin necesidad de banners de cookies ni documentos separados.

Los datos almacenados localmente permanecen en el dispositivo del usuario hasta su eliminación o hasta la desinstalación de la aplicación.

---

## 2.5 Base de datos local para uso sin conexión

GlutiEnd permite al usuario descargar en su dispositivo una copia local de datos relativos a productos alimenticios con el fin de permitir la consulta y el escaneo de productos incluso sin conexión a Internet.

Los paquetes de la base de datos sin conexión (**`gluten_free`**, **`euro_core`**, **`america_core`**, **`global_top`**) se generan a partir de los *dumps* públicos de **Open Food Facts** (distribuidos bajo licencia **ODbL 1.0**) y se descargan a través de **GitHub Releases** (en la versión Web mediante el proxy **Cloudflare Workers** por motivos técnicos de enrutamiento y seguridad CORS).

La base de datos sin conexión:

* contiene exclusivamente información relativa a productos alimenticios y **no contiene datos personales del usuario**;
* puede actualizarse o eliminarse por separado desde los Ajustes de la aplicación (mientras que la simple limpieza de caché conserva los productos guardados en el historial del usuario);
* constituye una copia estática actualizada en el momento de su publicación y, por tanto, podría no reflejar cambios o actualizaciones posteriores presentes en línea;
* no asocia automáticamente los productos consultados sin conexión al perfil personal del usuario ni los utiliza para crear perfiles conductuales.

Al restablecerse la conexión a Internet (y respetando las preferencias de red del usuario), la aplicación puede ejecutar una **verificación y sincronización automática en segundo plano** de la información relativa a los productos escaneados sin conexión, incluida la gestión de eventuales marcadores de eliminación u obsolescencia (*"lápidas" / tombstones*) para productos que ya no estén presentes o no estén actualizados.

---

## 2.6 Datos tratados para la contribución de productos mediante Cloudflare Workers y KV

Cuando un usuario autenticado decide voluntariamente enviar un nuevo producto o sus fotografías a **Open Food Facts** mediante la función específica de GlutiEnd, el flujo de datos se produce del siguiente modo:

1. El dispositivo del usuario transmite el **Firebase ID Token**, los datos estructurados del producto y las fotografías comprimidas seleccionadas al proxy edge **Cloudflare Workers (`glutiend-off-proxy`)**;
2. El Worker verifica criptográficamente la validez del Firebase ID Token a través de Firebase y lee el identificador único del usuario (**`uid`**);
3. **Seudonimización hacia Open Food Facts:** ningún dato identificativo en texto plano (`nombre`, `apellidos`, `correo electrónico`, número de teléfono o `uid` de Firebase) se transmite a Open Food Facts. El Worker calcula un identificador criptográfico con *salt* (**`app_uuid = SHA256(uid + salt)`**) y envía la contribución a Open Food Facts utilizando la cuenta de aplicación dedicada de GlutiEnd (**`OFF_USER_ID`**);
4. **Almacenamiento técnico en Cloudflare KV:** para garantizar la seguridad del servicio y prevenir abusos, se almacenan en **Cloudflare KV** las siguientes claves técnicas asociadas al `uid` del usuario:
   * clave **`rl:<uid>:<fecha>`**, utilizada para aplicar el límite diario máximo de **10 envíos/día** por usuario;
   * clave **`ban:<uid>`**, en su caso, registrada únicamente si el usuario es suspendido de la función de contribución por abusos, spam o incumplimiento de los Términos de Uso.

**Calificación jurídica del hash con *salt* (`SHA256(uid + salt)`)**

El identificador `app_uuid = SHA256(uid + salt)` constituye un **dato personal seudonimizado en el sentido del art. 4, punto 5, del RGPD por parte del Responsable** —y **no** un dato estrictamente anónimo— dado que el Responsable conoce la clave/*salt* utilizada y puede potencialmente volver a asociar dicho identificador al `uid` original y, por tanto, al perfil del usuario autenticado. El uso de la función hash con *salt* se adopta como medida de minimización y seguridad para evitar que los datos identificativos reales del usuario se comuniquen a Open Food Facts o queden expuestos públicamente.

---

## 2.7 Distinción entre tratamiento local en el dispositivo y transmisiones a terceros

Para garantizar la máxima transparencia sobre los flujos de información, se distinguen rigurosamente las operaciones ejecutadas exclusivamente en el dispositivo de las transmisiones hacia infraestructuras o terceros:

* **Tratamiento exclusivamente local (en el dispositivo):**
  * captura y decodificación de códigos de barras mediante la cámara;
  * recorte en perspectiva, redimensionado y compresión JPEG de las fotografías antes de su eventual envío confirmado;
  * reconocimiento óptico de caracteres (**OCR local / on-device**) sobre los textos de las etiquetas mediante `google_mlkit_text_recognition` en Android e iOS (función deshabilitada en Web), con eliminación inmediata del archivo temporal procesado y sin envío alguno de la imagen o del texto a servicios OCR en la nube;
  * almacenamiento local mediante *SharedPreferences* / *LocalStorage* para usuarios anónimos y caché/preferencias técnicas;
  * consulta de la base de datos SQLite sin conexión ya descargada en el dispositivo;
  * lectura del tema del sistema y detección inicial del idioma del dispositivo.
* **Transmisiones hacia proveedores y terceros:**
  * **Google Ireland Limited (Firebase Authentication y Cloud Firestore):** gestión de cuenta, sesión y sincronización en la nube para usuarios autenticados, reportes internos, votos y medidas antispam;
  * **Meta Platforms Ireland Limited / Google Ireland Limited (Social Login):** verificación de credenciales de autenticación en calidad de Responsables autónomos (solo durante el inicio de sesión elegido por el usuario);
  * **Cloudflare, Inc. (Cloudflare Workers y KV):** verificación criptográfica del token, enrutamiento técnico hacia Open Food Facts y GitHub Releases (en Web), aplicación de límites de envío (`rl:<uid>:<fecha>`) y eventuales suspensiones (`ban:<uid>`), transmisión en tránsito de las contribuciones de productos y fotografías confirmadas por el usuario;
  * **GitHub, Inc. (GitHub Pages y GitHub Releases):** suministro estático de la Web App y de los paquetes SQLite de bases de datos sin conexión (con recogida exclusiva de metadatos técnicos de conexión);
  * **Open Food Facts:** consulta de datos de productos y recepción voluntaria de los nuevos productos y fotografías comprimidas publicadas por el usuario autenticado (con `app_uuid` seudonimizado y cuenta de aplicación `OFF_USER_ID`, sin PII en texto plano);
  * **Google ML Kit SDK (Android/iOS):** sin transmisión de imágenes ni texto OCR; el SDK podría enviar a Google únicamente métricas técnicas de diagnóstico y error según lo precisado en los §§ 8 y 14.7.

---

# 3. Categorías especiales de datos personales (Art. 9 RGPD)

GlutiEnd permite al usuario configurar preferencias personales específicas orientadas a la consulta de información sobre productos alimenticios. Dichos ajustes pueden reflejar el estado de salud o necesidades alimentarias particulares del usuario y, por ello, pueden constituir **categorías especiales de datos personales** conforme al **art. 9 del Reglamento (UE) 2016/679 (RGPD)**.

Las opciones disponibles en la aplicación son las siguientes:

* **Aviso de Aditivos**: genera un aviso ante la presencia de ingredientes como almidones modificados o aromas cuyo origen no esté especificado, para que el usuario pueda realizar comprobaciones adicionales.
* **Filtro Estricto de Contaminación Cruzada**: marca como **"Prohibido"** cualquier alimento cuya etiqueta indique **"puede contener trazas de gluten"** o formulaciones equivalentes relativas a la posible contaminación por gluten.
* **Intolerancia a la Lactosa**: comprueba la presencia de ingredientes como lactosa, mantequilla, leche en polvo o suero lácteo, señalando su posible presencia conforme a la funcionalidad de la aplicación.

En el **primer inicio de la aplicación**, aparecen habilitadas por defecto únicamente las siguientes opciones preventivas genéricas:

* Aviso de Aditivos;
* Filtro Estricto de Contaminación Cruzada.

La opción **Intolerancia a la Lactosa** está inicialmente deshabilitada y puede activarse por el usuario en cualquier momento.

El tratamiento de dicha información como preferencia personalizada vinculada al estado de salud se realiza **exclusivamente previo consentimiento explícito del usuario**, conforme al **art. 9, apartado 2, letra a) del RGPD**.

El usuario es libre de modificar, activar o desactivar en cualquier momento dichos ajustes según sus necesidades personales.

Tales elecciones se realizan bajo la responsabilidad del usuario, quien reconoce que GlutiEnd constituye exclusivamente una **herramienta de apoyo informativo** y no sustituye:

* la verificación de las etiquetas de los productos;
* la información facilitada por el fabricante;
* el criterio de un médico o de otro profesional sanitario cualificado.

La eventual modificación de los ajustes y el uso de la información proporcionada por la aplicación se realizan, por tanto, **bajo el exclusivo riesgo del usuario**.

El usuario puede modificar en cualquier momento sus preferencias o retirar el consentimiento previamente prestado, sin que ello afecte a la licitud del tratamiento basado en el consentimiento previo a su retirada.

---

# 4. Finalidades del tratamiento

Los datos personales recogidos a través de GlutiEnd se tratan para las siguientes finalidades:

* permitir el escaneo de códigos de barras y la consulta de información sobre productos alimenticios;
* permitir la consulta de información sobre productos incluso sin conexión a Internet mediante la base de datos local descargada por el usuario, así como sincronizar y verificar automáticamente en segundo plano la información de los productos escaneados sin conexión al restablecerse la conectividad;
* permitir la personalización de la experiencia del usuario mediante la configuración de preferencias alimentarias y ajustes de la aplicación;
* permitir a los usuarios autenticados la sincronización de datos entre distintos dispositivos;
* permitir la participación en la comunidad interna mediante el envío, gestión, votación y consulta de reportes sobre productos;
* permitir a los usuarios autenticados contribuir a la base de datos pública colaborativa **Open Food Facts**, incluida la asistencia al rellenado mediante **OCR ejecutado localmente en el dispositivo**;
* gestionar la autenticación mediante proveedores externos como Google y Facebook;
* garantizar el correcto funcionamiento técnico de la aplicación, la seguridad de la infraestructura y la protección de los datos tratados;
* prevenir abusos, spam, manipulaciones de votos o reportes, sobrescrituras indebidas de productos (p. ej., comprobaciones de conflicto HTTP `409`) e incumplimientos de los Términos de Uso mediante verificación criptográfica de tokens, *rate limiting* y mecanismos de suspensión temporal/revocación.

---

# 5. Base jurídica del tratamiento

Cada flujo de tratamiento se sustenta en una base jurídica específica prevista por el RGPD:

* **Categorías especiales de datos personales (preferencias alimentarias/sanitarias, § 3):** consentimiento explícito del interesado (**art. 9, apdo. 2, letra a del RGPD**), libremente revocable en cualquier momento.
* **Prestación del servicio principal (escaneo de códigos de barras, consulta online/offline, verificación en segundo plano, almacenamiento local, autenticación, sincronización en Cloud Firestore, reportes internos):** ejecución del servicio solicitado por el usuario y medidas vinculadas a los Términos de Uso (**art. 6, apdo. 1, letra b del RGPD**).
* **Contribución voluntaria de nuevos productos y fotografías hacia Open Food Facts:** ejecución del servicio específicamente solicitado por el usuario (**art. 6, apdo. 1, letra b del RGPD**) así como acción voluntaria y consentimiento explícito del usuario manifestado antes de la transmisión para la publicación pública de los contenidos y fotografías bajo licencias libres (**art. 6, apdo. 1, letra a del RGPD**).
* **Seguridad de la infraestructura, prevención de abusos y seudonimización:** interés legítimo del Responsable (**art. 6, apdo. 1, letra f del RGPD**), previa evaluación de proporcionalidad y minimización, con referencia específica a:
  * verificación criptográfica del Firebase ID Token y protección antispam en reportes y votos;
  * *rate limiting* diario (clave `rl:<uid>:<fecha>` en Cloudflare KV), prevención de sobrescrituras indebidas (`409`) y gestión de eventuales suspensiones de la función de contribución (clave `ban:<uid>` en Cloudflare KV);
  * seudonimización del identificador de usuario mediante hash criptográfico con *salt* (`SHA256(uid + salt)`) para proteger la identidad real del usuario frente a Open Food Facts.
* **Obligaciones legales:** cumplimiento de obligaciones derivadas de la normativa europea o nacional aplicable (**art. 6, apdo. 1, letra c del RGPD**), cuando proceda.
* **Tecnologías de almacenamiento local estrictamente necesarias (*SharedPreferences*, *LocalStorage*, cookies técnicas):** exención del consentimiento conforme a la Directiva ePrivacy y al **art. 122, apartado 1, del D.Lgs. 196/2003**, por ser estrictamente necesarias para la prestación del servicio solicitado.

---

# 6. Menores

El uso de GlutiEnd está prohibido para menores de **14 años**.

De conformidad con el **art. 8 del RGPD** y el **art. 2-quinquies del Código de Privacidad italiano (D.Lgs. 196/2003, modificado por el D.Lgs. 101/2018)** en materia de consentimiento digital de menores, la aplicación no está destinada a usuarios menores de 14 años y no recaba conscientemente datos personales referidos a dichas personas.

Si el Responsable tiene conocimiento de la existencia de datos pertenecientes a un menor de 14 años, procederá a su pronta supresión.

---

# 7. Acceso a funcionalidades e información del dispositivo

Para garantizar el correcto funcionamiento de las funcionalidades ofrecidas, GlutiEnd puede acceder a determinadas funcionalidades e información del dispositivo del usuario.

## Cámara y selección de imágenes

La cámara (y la eventual selección de imágenes de la galería, cuando el usuario la utilice) se emplea para **dos finalidades rigurosamente distintas**:

* **1. Escaneo del código de barras (tratamiento exclusivamente local):**
  * La cámara se utiliza únicamente para detectar y decodificar el código de barras de los productos.
  * Las imágenes capturadas durante el escaneo del código de barras **no se guardan, transmiten ni utilizan para finalidades distintas de la decodificación local**.

* **2. Adición de un nuevo producto en Open Food Facts (solo usuarios autenticados):**
  * El usuario puede capturar o seleccionar fotografías del producto y de su etiqueta para proponer su incorporación a la base de datos pública **Open Food Facts**.
  * El recorte en perspectiva, la compresión en formato JPEG y el reconocimiento óptico de caracteres (**OCR local / on-device**, realizado mediante `google_mlkit_text_recognition` en Android e iOS; deshabilitado en Web) se realizan **exclusivamente de forma local en el dispositivo del usuario**.
  * El archivo temporal generado en el dispositivo para la ejecución del OCR se **elimina inmediatamente** al finalizar el proceso; **ninguna fotografía ni texto extraído se envía a servicios OCR en la nube**.
  * **Únicamente tras la revisión y confirmación explícita del usuario**, las imágenes comprimidas seleccionadas y los datos textuales confirmados se transmiten a través del proxy **Cloudflare Workers** a **Open Food Facts** para su publicación pública bajo licencia **CC BY-SA 3.0**.
  * **Aviso importante de privacidad:** dado que las imágenes enviadas pasan a ser públicas y libremente accesibles en Open Food Facts, se ruega expresamente al usuario **no encuadrar rostros, manos, personas, recibos de compra, documentos, matrículas, etiquetas personales ni otros datos personales** en las fotografías tomadas o seleccionadas.

---

## Conexión a Internet

Cuando resulta necesario, la aplicación comprueba el **estado y el tipo de conexión a Internet** (por ejemplo, **Wi-Fi frente a red de datos móviles**) para determinar si pueden utilizarse las funciones en línea y respetar la preferencia **Solo Wi-Fi** (en Android) o la protección de datos móviles (en Web) antes de descargar los catálogos sin conexión o realizar la sincronización y verificación en segundo plano de los productos escaneados sin conexión.

La conexión a Internet es necesaria, en particular, para:

* autenticarse mediante los proveedores compatibles;
* sincronizar los datos de los usuarios autenticados;
* acceder a los servicios en la nube utilizados por la aplicación;
* recuperar, verificar y actualizar información sobre productos y catálogos sin conexión;
* permitir la consulta y el envío de reportes de la comunidad y de nuevos productos a Open Food Facts.

El estado y el tipo de conexión se utilizan exclusivamente para la gestión técnica de las funcionalidades y la contención del consumo de datos del usuario, y no se almacenan ni se utilizan para fines de perfilado o seguimiento.

---

## Tema del sistema

El permiso relativo al tema del sistema se utiliza exclusivamente para adaptar automáticamente la interfaz gráfica de la aplicación al modo claro u oscuro configurado en el dispositivo del usuario.

---

## Idioma del dispositivo e idioma de la interfaz

En el primer inicio, la aplicación puede leer el idioma configurado en el dispositivo con el fin de determinar automáticamente el idioma de la interfaz.

El idioma así determinado se utiliza para configurar la interfaz y, para los usuarios autenticados, puede guardarse en la base de datos asociada a la cuenta con el fin de mantener y sincronizar la preferencia entre dispositivos.

El idioma de la interfaz no se utiliza para fines de perfilado, seguimiento ni publicidad.

---

# 8. Ausencia de publicidad, seguimiento y perfilado

GlutiEnd adopta una política estricta de protección de la privacidad de los usuarios.

La aplicación:

* es completamente gratuita;
* no contiene publicidad;
* no utiliza herramientas de analítica comercial ni conductual;
* no utiliza Google Analytics;
* no utiliza Firebase Crashlytics;
* no realiza perfilado de los usuarios;
* no realiza seguimiento entre aplicaciones ni entre sitios web;
* no vende datos personales;
* no comunica ni cede datos personales a terceros con fines comerciales o de marketing.

**Aclaraciones sobre componentes técnicos de terceros**

* **Google ML Kit (`google_mlkit_text_recognition`):** el OCR se ejecuta **íntegramente en el dispositivo (on-device)**, sin transmisión de fotografías ni textos extraídos a servidores Google Cloud OCR ni uso con fines publicitarios o de perfilado. Según documenta el proveedor para los SDK de ML Kit en Android, la biblioteca podría transmitir autónomamente a Google (mediante conexión HTTPS cifrada y sin cesión a terceros) información técnica limitada de diagnóstico y uso relativa al SDK (p. ej., modelo de dispositivo, versión de la app/SO, identificadores por instalación no destinados a identificar de forma unívoca al usuario, tipos de evento y códigos de error), exclusivamente para diagnóstico técnico del propio SDK.
* **Cloudflare Workers (`glutiend-off-proxy`):** el proxy edge se utiliza exclusivamente como intermediario técnico de red, seguridad, gestión de CORS / `User-Agent`, verificación criptográfica de tokens y *rate limiting*, sin ningún fin de analítica, seguimiento conductual ni perfilado comercial.

---

# 9. Conservación de los datos

## 9.1 Usuarios anónimos

Cuando el usuario utiliza GlutiEnd sin autenticación, los datos personales y las preferencias configuradas permanecen almacenados exclusivamente de forma local en el dispositivo mediante **SharedPreferences** (o *LocalStorage* en Web).

Dichos datos se conservan hasta que:

* el usuario los elimine mediante las funcionalidades disponibles en la aplicación;
* se desinstale la aplicación;
* se restablezca el dispositivo o se borren los datos locales.

Los reportes sobre productos enviados a la comunidad constituyen un tratamiento distinto y se conservan en la base de datos en la nube de la aplicación mientras resulten útiles para su consulta por parte de otros usuarios o hasta su retirada por obsolescencia o moderación.

---

## 9.2 Base de datos local para uso sin conexión

Los datos relativos a los productos contenidos en la base de datos sin conexión se conservan localmente en el dispositivo hasta que el usuario:

* elimine la base de datos mediante las funcionalidades disponibles en la aplicación;
* sustituya la base de datos por otra configuración o *tier*;
* desinstale la aplicación;
* elimine los datos locales correspondientes, cuando el sistema operativo lo prevea.

---

## 9.3 Usuarios autenticados

Para los usuarios autenticados, los datos se conservan mediante un sistema de **doble almacenamiento**:

* localmente en el dispositivo del usuario, para permitir un uso rápido de la aplicación;
* en la base de datos en la nube Cloud Firestore, para permitir la sincronización de la información entre dispositivos y el mantenimiento de las funciones asociadas a la cuenta.

Los datos asociados a la cuenta permanecen conservados hasta su supresión según lo descrito en el § 10.

---

## 9.4 Datos técnicos en Cloudflare KV

Las claves técnicas almacenadas en **Cloudflare KV** para la función de contribución de productos están sujetas a los siguientes plazos de conservación:

* **Clave de rate limiting (`rl:<uid>:<fecha>`):** conservada automáticamente con expiración **TTL de 24 horas**, transcurridas las cuales es eliminada automáticamente por los sistemas de Cloudflare KV.
* **Clave de suspensión/ban (`ban:<uid>`):** conservada durante el tiempo estrictamente necesario para proteger la seguridad del servicio, la integridad de la base de datos colaborativa y la prevención de abusos reiterados, y en todo caso hasta la revocación de la suspensión o por un máximo de **24 meses** desde la fecha de aplicación o desde la última constatación motivada de infracción, salvo obligación legal distinta o necesidad de formulación, ejercicio o defensa de reclamaciones. La medida está sujeta a revisión periódica o a solicitud motivada del interesado; la conservación del identificador técnico durante el periodo de suspensión tiene por objeto impedir intentos fraudulentos de elusión o reutilización abusiva del servicio de contribución.

---

## 9.5 Datos publicados en Open Food Facts

Los datos alimentarios, las fotografías y el identificador seudonimizado (`app_uuid`) transmitidos voluntariamente a **Open Food Facts** son conservados por esta última en calidad de Responsable autónomo del tratamiento según sus propias políticas de conservación ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy)) y conforme al carácter público y colaborativo de la base de datos bajo licencias abiertas (ODbL 1.0, DbCL 1.0 y CC BY-SA 3.0).

---

## 9.6 Registros técnicos de red y prestación

Los metadatos técnicos de conexión y los registros de infraestructura tratados incidentalmente por los proveedores de red y alojamiento (**Cloudflare, Inc.** y **GitHub, Inc. / GitHub B.V.**) para garantizar la seguridad, disponibilidad y prestación de los servicios se conservan durante los plazos técnicos limitados previstos por los respectivos DPA y políticas de seguridad.

---

# 10. Derecho de supresión y gestión de la cuenta (Art. 17 RGPD)

El usuario dispone de dos vías distintas para gestionar la eliminación de sus datos en poder del Responsable, sin perjuicio de las limitaciones relativas a los contenidos ya publicados en Open Food Facts.

## 10.1 Eliminación de la cuenta mediante función interna de la aplicación

Si el usuario utiliza la función interna específica de eliminación de cuenta disponible en GlutiEnd (previa verificación de sesión reciente), la aplicación procede secuencialmente a:

* eliminar los documentos asociados al `uid` en **Cloud Firestore** (ajustes, preferencias alimentarias e historial de escaneos) y anonimizar los eventuales reportes internos enviados a la comunidad (eliminando la vinculación con el `uid`);
* eliminar el correspondiente **perfil de autenticación de Firebase Authentication**, suprimiendo definitivamente la asociación con correo electrónico, nombre, apellidos y eventuales datos del proveedor;
* borrar los datos locales almacenados en el dispositivo para dicha cuenta.

La eliminación mediante la función interna **no elimina automáticamente** eventuales claves técnicas en **Cloudflare KV** (`rl:<uid>:<fecha>`, que expira automáticamente a las 24 horas, o eventuales claves `ban:<uid>` sujetas al § 9.4) ni las contribuciones (datos y fotografías) ya publicadas en **Open Food Facts** (§ 10.3). Si debido a errores de red o interrupciones parciales durante el procedimiento quedara algún registro residual en Cloud Firestore, el usuario podrá solicitar la verificación y supresión completa conforme al § 10.2.

---

## 10.2 Supresión completa y definitiva de los datos (Data Wipe)

Si el usuario desea la supresión física completa y definitiva de todos los registros asociados a su identificador presentes en los sistemas en la nube controlados por el Responsable, deberá enviar una solicitud explícita a:

**supporto-glutiend@googlegroups.com**

La solicitud debe enviarse **antes de proceder a la eliminación del perfil a través de la aplicación**, utilizando la misma dirección de correo electrónico asociada a la cuenta empleada para el acceso, a fin de que el Responsable pueda verificar la identidad del solicitante e identificar correctamente el `uid` vinculado.

Si el usuario elimina previamente su perfil desde la aplicación sin haber enviado la solicitud de *Data Wipe*, podría no resultar posible verificar la identidad del solicitante ni localizar los datos anteriormente asociados a la cuenta eliminada.

Tras verificar la identidad (y sin dilación indebida, en todo caso dentro de **1 mes** desde la recepción conforme al art. 12, apdo. 3, del RGPD), el Responsable procederá a la supresión definitiva de:

* los documentos asociados al `uid` en Cloud Firestore;
* las eventuales claves técnicas residuales vinculadas al `uid` en **Cloudflare KV** (incluida cualquier clave `rl:<uid>:<fecha>` si siguiera activa antes de su expiración automática a las 24 horas), **sin perjuicio de la eventual conservación temporal de una clave `ban:<uid>` activa** cuando resulte estrictamente necesaria y proporcionada para la protección frente a abusos o para la formulación, el ejercicio o la defensa de reclamaciones, conforme al **art. 17, apdo. 3, letra e)** y al **art. 6, apdo. 1, letra f) del RGPD**, respetando el principio de minimización.

---

## 10.3 Limitación fundamental al derecho de supresión frente a Open Food Facts

**Se informa expresamente al usuario de que, una vez confirmados, enviados y publicados los datos del producto y las fotografías en Open Food Facts, dichos contenidos salen del control técnico y jurídico del Responsable** y pasan a formar parte de una base de datos pública gestionada por **Open Food Facts** (como **Responsable autónomo del tratamiento**) bajo licencias libres e irrevocables (**ODbL 1.0 / DbCL 1.0 / CC BY-SA 3.0**).

En consecuencia:

* **ni la eliminación de la cuenta en la app ni la solicitud de *Data Wipe* enviada al Responsable eliminan los productos o fotografías ya publicados en Open Food Facts**, ni las copias ya extraídas o redistribuidas lícitamente por terceros en virtud de dichas licencias abiertas;
* para cualquier solicitud de acceso, rectificación o supresión (arts. 15–17 RGPD) relativa a contenidos presentes en Open Food Facts, el usuario deberá dirigirse directamente a **Open Food Facts** a través de **`privacy@openfoodfacts.org`**, dentro de los límites previstos por la normativa vigente, la Política de Privacidad de Open Food Facts y las características de las licencias abiertas aplicables.

---

# 11. Derechos del interesado

De conformidad con los artículos 15 a 22 del RGPD, el interesado puede ejercer en cualquier momento el derecho a:

* obtener confirmación de la existencia de sus datos personales y acceder a ellos (art. 15 RGPD);
* solicitar la rectificación de los datos inexactos o la compleción de los incompletos (art. 16 RGPD);
* solicitar la supresión de los datos en los casos previstos por la normativa y con los límites indicados en el § 10.3 (art. 17 RGPD);
* obtener la limitación del tratamiento (art. 18 RGPD);
* recibir sus datos en un formato estructurado, de uso común y lectura mecánica, cuando sea aplicable (art. 20 RGPD);
* oponerse al tratamiento basado en el interés legítimo del Responsable por motivos relacionados con su situación particular (art. 21 RGPD);
* retirar el consentimiento previamente prestado en cualquier momento, sin que ello afecte a la licitud del tratamiento basado en el consentimiento previo a su retirada (art. 7, apdo. 3 RGPD);
* presentar una reclamación ante el **Garante italiano de Protección de Datos Personales** ([https://www.garanteprivacy.it](https://www.garanteprivacy.it)) o ante la autoridad de control competente en el Estado miembro de su residencia habitual o lugar de trabajo (art. 77 RGPD).

Para el ejercicio de sus derechos, puede contactar con el Responsable en:

**supporto-glutiend@googlegroups.com**

El Responsable responde a las solicitudes sin dilación indebida y, en todo caso, en el plazo de **1 mes** desde su recepción (prorrogable por 2 meses adicionales en casos de especial complejidad, previa comunicación al interesado conforme al art. 12, apdo. 3 RGPD).

---

# 12. Seguridad de los datos

Los datos personales se tratan mediante herramientas informáticas y medidas técnicas y organizativas adecuadas para garantizar su confidencialidad, integridad, disponibilidad y resiliencia, de conformidad con el **art. 32 RGPD**.

Entre las principales medidas adoptadas se encuentran:

* **cifrado en tránsito** mediante protocolos HTTPS/TLS para todas las comunicaciones entre la aplicación, el proxy edge y los servicios en la nube;
* **seudonimización** del identificador de usuario mediante hash criptográfico con *salt* (`SHA256(uid + salt)`) antes de remitir las contribuciones a Open Food Facts;
* **verificación criptográfica en el edge/servidor del Firebase ID Token** por parte de Cloudflare Workers antes de procesar cualquier solicitud de contribución;
* **eliminación inmediata de los archivos temporales OCR** en el dispositivo al finalizar el procesamiento local;
* **refuerzo de las Firestore Security Rules**, con controles de autorización granulares, validación estructural y límites antispam en reportes y votos;
* **rate limiting diario** y mecanismos de control de conflictos y suspensión para evitar sobrescrituras o abusos;
* limitación del acceso a los datos en la nube exclusivamente a las partes autorizadas mediante las medidas de seguridad ofrecidas por Firebase y Cloudflare.

---

# 13. Modificaciones de la presente Política de Privacidad

El Responsable se reserva el derecho de modificar o actualizar la presente Política de Privacidad para adaptarla a:

* cambios normativos o resoluciones de las autoridades de control;
* evoluciones técnicas de la aplicación o de los proveedores utilizados;
* variaciones en las modalidades o finalidades del tratamiento de datos personales.

La versión actualizada estará disponible dentro de la aplicación y en el sitio web oficial de GlutiEnd, indicando el nuevo número de versión y la fecha de última actualización. En caso de modificaciones sustanciales que afecten a los tratamientos o destinatarios de los datos, la aplicación solicitará nuevamente su lectura y, cuando sea necesario, la renovación de la aceptación y del consentimiento explícito del usuario.

---

# 14. Proveedores de Servicios y Transferencia de Datos

Para la prestación de las funcionalidades ofrecidas por GlutiEnd, el Responsable recurre a proveedores tecnológicos cualificados que tratan datos personales dentro de los límites estrictamente necesarios para la ejecución de los servicios descritos.

## 14.1 Infraestructura en la nube (Google Firebase)

Para las funcionalidades de autenticación y almacenamiento de datos, GlutiEnd utiliza la plataforma **Google Firebase**, prestada por **Google Ireland Limited**, con sede en Gordon House, Barrow Street, Dublín 4, Irlanda.

En particular, la aplicación utiliza:

* **Firebase Authentication**, para la gestión de la autenticación de los usuarios;
* **Cloud Firestore**, para el almacenamiento y la sincronización de los datos de los usuarios autenticados y de los reportes de la comunidad.

Para los tratamientos realizados por cuenta del Responsable en el marco de los servicios de Firebase, **Google Ireland Limited actúa como Encargado del Tratamiento conforme al art. 28 RGPD**, sin perjuicio de las eventuales actividades de tratamiento en las que Google actúe como Responsable autónomo según la documentación oficial de privacidad de Firebase.

---

## 14.2 Localización de los datos y transferencias a terceros países (Firebase)

La base de datos **Cloud Firestore** utilizada por GlutiEnd está configurada en la multirregión europea:

**`eur3` – Europa (`europe-west1` Bélgica y `europe-west4` Países Bajos, con región *witness* `europe-north1` Finlandia)**

correspondiente a infraestructuras ubicadas íntegramente dentro de la Unión Europea.

Si Google realizara transferencias técnicas de datos personales hacia países situados fuera del Espacio Económico Europeo (EEE), dichas transferencias se efectuarán conforme a los artículos 44 y siguientes del RGPD y estarán garantizadas mediante instrumentos reconocidos, entre ellos:

* el **Marco de Privacidad de Datos UE-EE. UU. (DPF)**, cuando proceda;
* las **Cláusulas Contractuales Tipo (SCC)** aprobadas por la Comisión Europea.

---

## 14.3 Servicios de autenticación mediante proveedores externos (Social Login)

El usuario puede optar por autenticarse mediante:

* Google;
* Facebook.

Durante el procedimiento de autenticación:

* **Google Ireland Limited**;
* **Meta Platforms Ireland Limited**

actúan como **Responsables Autónomos del Tratamiento**, limitadamente a las actividades necesarias para verificar las credenciales, gestionar la identidad digital y prestar el servicio de autenticación.

GlutiEnd recibe exclusivamente los datos necesarios para la creación y gestión de la cuenta (nombre, apellidos, dirección de correo electrónico y eventual número de teléfono disponible). Para cualquier otro tratamiento realizado directamente por los proveedores externos se remite a sus respectivas políticas de privacidad oficiales (Google Privacy Policy y Meta Privacy Policy).

---

## 14.4 Cloudflare, Inc. (Infraestructura Proxy Edge y Rate Limiting – Workers y KV)

Para el enrutamiento seguro de las solicitudes Web (hacia Open Food Facts y GitHub Releases), la gestión de contribuciones de productos (Móvil y Web), la verificación de tokens de Firebase y el *rate limiting* / gestión de suspensiones mediante KV, GlutiEnd utiliza los servicios **Cloudflare Workers** y **Cloudflare KV** prestados por **Cloudflare, Inc.** (con sede en Estados Unidos).

* **Rol de privacidad:** para el tratamiento de datos personales realizado por cuenta del Responsable mediante los servicios Workers y KV, **Cloudflare, Inc. actúa como Encargado del Tratamiento conforme al art. 28 RGPD**, sobre la base del **Cloudflare Customer Data Processing Addendum (DPA)**. Para actividades de infraestructura propias (como la gestión administrativa de la cuenta de cliente o la protección general de su red global), Cloudflare puede actuar como Responsable autónomo dentro de los límites de su propia Política de Privacidad.
* **Datos tratados:** metadatos técnicos de conexión (p. ej., dirección IP), Firebase ID Token (solo para verificación), `uid` (para la gestión de las claves técnicas `rl:<uid>:<fecha>` y `ban:<uid>` en KV), carga útil del producto y fotografías comprimidas en tránsito hacia Open Food Facts.
* **Transferencias fuera del EEE:** dada la naturaleza distribuida de la red global de Cloudflare, los datos pueden tratarse también fuera del EEE (incluidos los Estados Unidos). Dichas transferencias se regulan conforme a los arts. 44 ss. RGPD mediante la certificación en el **Marco de Privacidad de Datos UE-EE. UU. (DPF)** (cuando proceda) y las **Cláusulas Contractuales Tipo (SCC – Módulo 2: Responsable a Encargado)** aprobadas por la Comisión Europea, junto con las medidas técnicas y organizativas complementarias previstas en el DPA de Cloudflare.

---

## 14.5 GitHub, Inc. y GitHub B.V. (Alojamiento de Web App y Descarga de Bases de Datos Offline – GitHub Pages y GitHub Releases)

Para la prestación de la versión Web de GlutiEnd (**GitHub Pages**) y la distribución de los archivos SQLite de los catálogos sin conexión (**GitHub Releases**), el Responsable utiliza la infraestructura prestada por **GitHub, Inc.** (88 Colin P. Kelly Jr. St., San Francisco, CA, Estados Unidos) y, para los usuarios situados en el Espacio Económico Europeo (EEE), por **GitHub B.V.** (Prins Bernhardplein 200, 1097JB Ámsterdam, Países Bajos).

* **Rol de privacidad:** GitHub trata los datos técnicos vinculados a la entrega estática de la página y de los paquetes descargados, así como a la seguridad de su plataforma, conforme a la *GitHub General Privacy Statement* (actuando como Responsable autónomo respecto de los registros de infraestructura y seguridad de su plataforma).
* **Datos tratados:** exclusivamente metadatos técnicos de conexión (p. ej., dirección IP, *user-agent* y registros técnicos de descarga) necesarios para entregar los archivos estáticos solicitados por el navegador o la aplicación (filtrados en Web a través del proxy Cloudflare Workers). No se transmite a GitHub ningún dato de salud ni datos de cuenta de GlutiEnd.
* **Transferencias fuera del EEE:** garantizadas conforme a los arts. 44 ss. RGPD mediante la certificación de GitHub en el **Marco de Privacidad de Datos UE-EE. UU. (DPF)** y/o las **Cláusulas Contractuales Tipo (SCC)** previstas en los términos oficiales de GitHub.

---

## 14.6 Open Food Facts (Base de Datos Colaborativa Destinataria de las Contribuciones)

Para la consulta de productos alimenticios y la publicación voluntaria de los nuevos productos y fotografías confirmados por el usuario autenticado, GlutiEnd interactúa con **Open Food Facts**, asociación sin ánimo de lucro constituida conforme a la ley francesa de 1 de julio de 1901 (*association « Loi 1901 »*), con sede en **21 rue des Iles, 94100 Saint-Maur-des-Fossés, Francia (UE/EEE)** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

* **Rol de privacidad:** **Responsable autónomo del tratamiento** respecto de todas las contribuciones (datos del producto y fotografías) y metadatos técnicos recibidos en su servicio.
* **Datos recibidos:** datos estructurados del producto alimenticio, fotografías comprimidas seleccionadas por el usuario (publicadas bajo licencia **CC BY-SA 3.0**), identificador de la cuenta de aplicación de GlutiEnd (`OFF_USER_ID`) e identificador seudonimizado **`app_uuid` (`SHA256(uid + salt)`)**. **No se transmite ninguna PII en texto plano** (nombre, apellidos, correo electrónico, teléfono ni `uid` de Firebase) a Open Food Facts.
* **Transferencias fuera del EEE:** los servidores principales de la asociación están ubicados en Francia (UE/EEE). Para cualquier detalle sobre el tratamiento autónomo, los derechos del interesado y los subencargados de Open Food Facts, se remite a su Política de Privacidad oficial ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy), contacto **`privacy@openfoodfacts.org`**) y a sus Términos de Uso ([https://world.openfoodfacts.org/terms-of-use](https://world.openfoodfacts.org/terms-of-use)).

---

## 14.7 Google ML Kit (Reconocimiento Óptico de Caracteres Local / On-Device)

La función de lectura asistida de etiquetas mediante OCR en dispositivos Android e iOS utiliza la biblioteca **Google ML Kit (`google_mlkit_text_recognition`)**. El procesamiento de la imagen y la extracción del texto tienen lugar **exclusivamente de forma local en el dispositivo**, sin transmisión de las fotografías ni del texto reconocido a servidores de Google Cloud OCR. El eventual envío de métricas técnicas de diagnóstico y error por parte del SDK hacia Google se produce únicamente para fines técnicos del propio SDK conforme a la documentación oficial para desarrolladores de Google ML Kit, sin fines publicitarios ni cesión a terceros.

---

# 15. Ausencia de decisiones automatizadas (Art. 22 RGPD)

GlutiEnd utiliza filtros y criterios informativos configurados por la aplicación para ofrecer indicaciones relativas a productos alimenticios.

Las clasificaciones generadas por la aplicación, tales como **"Prohibido"**, **"Permitido"**, **"Precaución"** o indicaciones equivalentes, constituyen exclusivamente información de apoyo basada en los datos disponibles y en los ajustes seleccionados por el usuario.

**La aplicación no realiza tratamientos automatizados de toma de decisiones que produzcan efectos jurídicos o afecten significativamente de modo similar al usuario conforme al art. 22 RGPD.**

---

# 16. Idioma de las Políticas y de los Términos

La presente Política de Privacidad, así como los Términos y Condiciones de Uso y cualesquiera otros documentos legales relativos a la Aplicación, han sido redactados originalmente en **idioma italiano**. Las eventuales traducciones a otros idiomas se facilitan exclusivamente a título de cortesía y para facilitar la comprensión por parte del Usuario. En caso de discrepancias, incongruencias o divergencias interpretativas entre la versión en idioma italiano y cualquier versión traducida, prevalecerá la versión en idioma italiano, dentro de los límites máximos permitidos por la normativa aplicable.

---

# Contacto del Responsable del Tratamiento

**Emanuele Ciotola**

**Correo electrónico:**
**supporto-glutiend@googlegroups.com**
''';
