{**********************************************}
{   TeeChart Office - Constant strings         }
{   Copyright (c) 2001-2018 by Steema Software }
{   All Rights Reserved.                       }
{**********************************************}
unit TeeOfficeConstants;
{$I TeeDefs.inc}

interface

Const
  { DO NOT TRANSLATE ! }
  TeeChartServer             = 'http://www.steema.net/';
  TeeChartWeb                = 'http://www.steema.com/';
  TeeSteemaGetPassword       = TeeChartServer+'scripts/TeeGetPassword.exe';
  TeeSteemaUploadGallery     = TeeChartServer+'scripts/teeupload.exe?login=%s&Password=%s&ID=%s';

var
  TeeMsg_ZoomInstructions,
  TeeMsg_ScrollInstructions,
  TeeMsg_DrawLineInstructions,

  TeeMsg_SureToDeleteDataSet,
  TeeMsg_Select,
  TeeMsg_EMail,
  TeeMsg_Open,
  TeeMsg_New,
  TeeMsg_ImportingWeb,
  TeeMsg_Annotation,
  TeeMsg_Modified,

  TeeMsg_Next,
  TeeMsg_OK,
  TeeMsg_Close,
  TeeMsg_Go,
  TeeMsg_Upload,

  TeeMsg_CannotGetVersion,

  TeeMsg_CannotGetNewVersion,

  TeeMsg_WrongVersion,
  TeeMsg_HasLatestVersion,
  TeeMsg_ClickToUpdateVersion,
  TeeMsg_UpdateButton,
  TeeMsg_WrongZip,
  TeeMsg_VersionReceived,

  TeeMsg_SelectFolder,
  TeeMsg_EmailNotValid,
  TeeMsg_NameNotValid,
  TeeMsg_WrongPassword,

  TeeMsg_WrongChartID,
  TeeMsg_CannotObtainPassword,
  TeeMsg_PasswordSent,
  TeeMsg_Congrats,

  TeeMsg_UploadingWeb,
  TeeMsg_Uploaded,

  TeeMsg_TitleEditor,
  TeeMsg_EnterValue,
  TeeMsg_PointWidth,
  TeeMsg_PointHeight,

  TeeMsg_Position,
  TeeMsg_Size,

  TeeMsg_BetaWarning,

  TeeMsg_Caps,
  TeeMsg_Num,
  TeeMsg_SCR,

  TeeMsg_SaveAs,

  TeeMsg_ShouldClose,
   
  TeeMsg_Table,
  TeeMsg_Query             : String;

Procedure TeeOfficeEnglish;

Procedure TeeOfficeSpanish;
Procedure TeeOfficeCatalan;
Procedure TeeOfficeGalician;
Procedure TeeOfficeGerman;
Procedure TeeOfficeFrench;
Procedure TeeOfficeBrazil;
Procedure TeeOfficeDanish;
Procedure TeeOfficeDutch;
Procedure TeeOfficeSwedish;
Procedure TeeOfficeChinese;
Procedure TeeOfficeChineseSimp;
Procedure TeeOfficePortuguese;
Procedure TeeOfficeRussian;
Procedure TeeOfficeItalian;
Procedure TeeOfficeNorwegian;
Procedure TeeOfficeJapanese;
Procedure TeeOfficePolish;
Procedure TeeOfficeSlovene;
Procedure TeeOfficeTurkish;
Procedure TeeOfficeHungarian;

implementation

Uses TeeSpanish, TeeCatalan, TeeGerman, TeeFrench, TeeDanish, TeeDutch,
     TeeChinese, TeeBrazil, TeeSwedish, TeeChineseSimp, TeePortuguese,
     TeeRussian, TeeItalian, TeeNorwegian, TeeJapanese, TeePolish,
     TeeSlovene, TeeTurkish, TeeHungarian, TeeGalician,
     TeeConst, TeeProCo, SysUtils;

Procedure SetEnglishConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

Procedure TeeOfficeEnglish;
begin
  SetEnglishConstants;
  TeeSetEnglish;
end;

Procedure TeeOfficeSpanish;

Procedure SetSpanishConstants;
begin
  TeeMsg_ZoomInstructions    :='Arrastrar ratуn derecha-abajo para zoom. Izquierda-arriba para quitar zoom.';
  TeeMsg_ScrollInstructions  :='Arrastrar ratуn para desplazar el contenido del grбfico.';
  TeeMsg_DrawLineInstructions:='Arrastrar ratуn para dibujar, seleccionar y mover lineas.';

  TeeMsg_SureToDeleteDataSet :='їSeguro que desea eliminar la Tabla?';
  TeeMsg_Select              :='Selecciona';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Abrir';
  TeeMsg_New                 :='Nuevo';
  TeeMsg_ImportingWeb        :='Importando del Web: %s';
  TeeMsg_Annotation          :='Anotaciуn';
  TeeMsg_Modified            :='Modific.';

  TeeMsg_Next                :='&Siguiente >';
  TeeMsg_OK                  :='Aceptar';
  TeeMsg_Close               :='Cerrar';
  TeeMsg_Go                  :='&Ir !';
  TeeMsg_Upload              :='&Subir !';

  TeeMsg_CannotGetVersion    :='No se puede obtener la versiуn mбs actual.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='No se puede descargar la versiуn mбs actual.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Nъmero de versiуn recibido errуneo.';
  TeeMsg_HasLatestVersion    :='Ya tiene la ъltima versiуn.';
  TeeMsg_ClickToUpdateVersion:='Pulse Actualizar para recibir la versiуn actualizada.';
  TeeMsg_UpdateButton        :='&Actualizar...';
  TeeMsg_WrongZip            :='Archivo de versiуn recibido incorrecto.';
  TeeMsg_VersionReceived     :='Ultima versiуn recibida. Pulse Aceptar para instalar.';

  TeeMsg_SelectFolder        :='Seleccionar Carpeta';
  TeeMsg_EmailNotValid       :='La direcciуn de Correo no es correcta.';
  TeeMsg_NameNotValid        :='Por favor escriba su Nombre.';
  TeeMsg_WrongPassword       :='La contraseсa estб vacia. Por favor escriba su contraseсa o '+#13+
                               'pulse el botуn Obtener Contraseсa para recibirla por correo.';
  TeeMsg_WrongChartID        :='El nombre de grбfico estб vacio. Por favor escriba un nombre de grбfico para '+
                               'identificarlo en la Galeria Web.';

  TeeMsg_CannotObtainPassword:='No es posible conectar para obtener su contraseсa.';
  TeeMsg_PasswordSent        :='Se ha enviado la Contraseсa a su direcciуn de Correo.';
  TeeMsg_Congrats            :='Felicidades.'+#13+'Ha sido incluido el base de datos de usuarios de '+
                              'la galeria de grбficos Web.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Subiendo %s a la galeria Web...';
  TeeMsg_Uploaded       :='%s ha sido cargado en la galeria Web.';

  TeeMsg_TitleEditor         :='Editor de Tнtulo';
  TeeMsg_EnterValue          :='Entrar valor';
  TeeMsg_PointWidth          :='Ancho';
  TeeMsg_PointHeight         :='Alto';

  TeeMsg_Position            :='Posiciуn: %d,%d';
  TeeMsg_Size                :='Tamaсo: %d x %d';

  TeeMsg_BetaWarning         :='Nota: '+
                              'Este Software es Pre-Release.'+#13+#13+
                              'Algunas funciones pueden ser incompletas o'+#13+
                              'eliminadas en la versiуn final del producto.'+#13+#13+
                              'Envienos preguntas y sugerencias en nuestro web:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='MAYU';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='DES';
  TeeMsg_SaveAs             :='Guardar como...';
  TeeMsg_ShouldClose        :='Por favor cierre y rearranque la aplicaciуn.';
  TeeMsg_Table              :='Tabla';
  TeeMsg_Query              :='Consulta';
end;

begin
  SetSpanishConstants;
  TeeSetSpanish;

  if TeeSpanishLanguage.IndexOf('NEW USING WIZARD')=-1 then
  with TeeSpanishLanguage do
    Text:=Text+#13+
    'NEW USING WIZARD=Nuevo usando Asistente'#13+
    'OPEN=Abrir'+#13+
    'SAVE AS=Guardar como'#13+
    'SAVE AS...=Guardar como...'#13+
    'REOPEN=Reabrir'#13+
    'ABOUT=Acerca de'+#13+
    'PROPERTIES=Propiedades'+#13+
    'CHART TOOLS=Herramientas'+#13+
    'HELP INDEX=Indice de la Ayuda'+#13+
    'WHAT''S THIS ?=Quй es esto?'+#13+
    'VIEW=Ver'+#13+
    'STATUS BAR=Barra de estado'+#13+
    'GALLERY=Galerнa'+#13+
    'TOOLBARS=Barras de Herramientas'#13+
    'PAGE=Pбgina'#13+
    'AS TAB=Como tapeta'#13+
    'AS WINDOW=Como ventana'#13+
    'HIDE=Ocultar'#13+
    'UPDATE VERSION=Actualizar versiуn'#13+
    'TEXT MODE=Modo Texto'#13+
    'ONLINE SUPPORT=Soporte en lнnea'#13+
    'EXIT=Salir'#13+
    'SEND BY E-MAIL=Enviar por Correo'#13+
    'TEXT LABELS=Etiquetas'#13+
    'DUPLICATE=Duplicar'#13+
    'SELECT ALL=Seleccionar Todas'#13+
    'MOVE UP=Mover Arriba'#13+
    'MOVE DOWN=Mover Abajo'#13+
    'HIDE SERIES LIST=Ocultar Lista'#13+
    'VIEW 3D=Ver en 3D'#13+
    'AUTO SIZE=Tamaсo Autom.'#13+
    'ADD ANNOTATION=Aсadir Anotaciуn'#13+
    'ENABLE ZOOM=Permitir Zoom'#13+
    'ENABLE SCROLL=Permitir Desplazamiento'#13+
    'DRAW LINES=Dibujar Lineas'#13+
    'SHOW HINTS=Ver Ayudas'#13+
    'COLOR EACH POINT=Colorear puntos'#13+
    'PROPERTY=Propiedad'#13+
    'MODIFIED=Modific.'#13+
    'SIDE MARGINS=Margenes laterales'#13+
    'RIGHT SIDE=Lado derecho'#13+
    'ALIGN TO TOP=Alinear arriba'#13+
    'ALIGN TO BOTTOM=Alinear abajo'#13+
    'FONT COLOR=Color de Fuente'#13+
    'FONT NAME=Nombre de Fuente'#13+
    'FONT SIZE=Tamaсo de Fuente'#13+
    'BOLD=Negrita'#13+
    'ITALIC=Cursiva'#13+
    'UNDERLINE=Subrayado'#13+
    'STRIKE OUT=Tachado'#13+
    'LEFT JUSTIFY=Ajustar a la Izquierda'#13+
    'RIGHT JUSTIFY=Ajustar a la Derecha'#13+
    'INTER-CHAR SIZE=Espacio entre caracteres'#13+
    'HIDE INSPECTOR=Ocultar Inspector'#13+
    'SELECT=Selecciona'#13+
    'CUSTOM POSITION=Posiciуn cust.'#13+
    'CAPS=MAYU'#13+
    'NUM=NUM'#13+
    'SCR=DES'#13+
    'YES=Sн'#13+
    'NO=No'#13+
    'CHECK-BOXES=Casillas'#13+
    'ANNOTATION=Anotaciуn'#13+
    'CONNECT TO STEEMA.COM TO UPDATE THIS SOFTWARE.=Conecte a Steema.com para actualizar su versiуn.'#13+
    'CURRENT VERSION=Versiуn actual'#13+
    'LATEST VERSION=Ultima versiуn'#13+
    'CONNECT=Conectar'#13+
    'UPDATE=Actualizar'#13+
    'HANDLES=Lбpiz'#13+
    'DRAG POINT=Arrastrar puntos'#13+
    'DRAG STYLE=Estilo arrastre'#13+
    'LANGUAGE=Lenguaje'#13+
    'RED=Rojo'#13+
    'GREEN=Verde'#13+
    'BLUE=Azul'#13+
    'WHITE=Blanco'#13+
    'YELLOW=Amarillo'#13+
    'BLACK=Negro'#13+
    'SILVER=Plata'#13+
    'DKGRAY=Gris oscuro'#13+
    'BTNFACE=Gris'#13+
    'GRAY SCALE VISUAL=Grises visual'#13+
    'INVERTED GRAY SCALE=Grises Invertidos'#13+
    'FORMATTING=Formato'#13+
    'FLOATING POINT=Decimal'#13+
    'DATE-TIME=Fecha / Hora'#13+
    'CHOOSE AN OPTION=Escoja una opciуn'#13+
    'IMPORTING FROM WEB: %S=Importando del web: %s'#13+
    'GO !=Ir !'#13+
    'UPLOAD !=Subir !'#13+
    'YOUR NAME=Su Nombre'#13+
    'YOUR E-MAIL=Su e-Mail'#13+
    'PASSWORD=Contraseсa'#13+
    'OBTAIN PASSWORD=Obtener Contraseсa'#13+
    'FIRST=Primera'#13+
    'PRIOR=Anterior'#13+
    'NEXT=Siguiente'#13+
    'LAST=Ultima'#13+
    'CREATE NEW DATASET=Crear nueva Tabla o Consulta'#13+
    'DATASET STYLE=Tipo de Base de Datos'#13+
    'SQL QUERY=Consulta SQL'#13+
    'FROM=Desde'#13+
    'TO=Hasta'#13+
    'STEP=Cada'#13+
    'VALUE=Valor'#13+
    'EXCEL FILE=Archivo Excel'#13+
    'WORKSHEET=Libro'#13+
    'VALUES RANGE=Rango Valores'#13+
    'LABELS RANGE=Rango Textos'#13+
    'FOCUS=Resaltar'#13+
    'EXPLODE=Expandir'#13+
    'AUTOSIZE=Tamaсo Auto.'#13
    ;
end;

Procedure TeeOfficeGalician;

Procedure SetGalicianConstants;
begin
  TeeMsg_ZoomInstructions    :='Arrastrar ratуn derecha-abajo para zoom. Izquierda-arriba para quitar zoom.';
  TeeMsg_ScrollInstructions  :='Arrastrar ratуn para desplazar el contenido del grбfico.';
  TeeMsg_DrawLineInstructions:='Arrastrar ratуn para dibujar, seleccionar y mover lineas.';

  TeeMsg_SureToDeleteDataSet :='їSeguro que desea eliminar la Tabla?';
  TeeMsg_Select              :='Selecciona';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Abrir';
  TeeMsg_New                 :='Nuevo';
  TeeMsg_ImportingWeb        :='Importando del Web: %s';
  TeeMsg_Annotation          :='Anotaciуn';
  TeeMsg_Modified            :='Modific.';

  TeeMsg_Next                :='&Siguiente >';
  TeeMsg_OK                  :='Aceptar';
  TeeMsg_Close               :='Cerrar';
  TeeMsg_Go                  :='&Ir !';
  TeeMsg_Upload              :='&Subir !';

  TeeMsg_CannotGetVersion    :='No se puede obtener la versiуn mбs actual.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='No se puede descargar la versiуn mбs actual.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Nъmero de versiуn recibido errуneo.';
  TeeMsg_HasLatestVersion    :='Ya tiene la ъltima versiуn.';
  TeeMsg_ClickToUpdateVersion:='Pulse Actualizar para recibir la versiуn actualizada.';
  TeeMsg_UpdateButton        :='&Actualizar...';
  TeeMsg_WrongZip            :='Archivo de versiуn recibido incorrecto.';
  TeeMsg_VersionReceived     :='Ultima versiуn recibida. Pulse Aceptar para instalar.';

  TeeMsg_SelectFolder        :='Seleccionar Carpeta';
  TeeMsg_EmailNotValid       :='La direcciуn de Correo no es correcta.';
  TeeMsg_NameNotValid        :='Por favor escriba su Nombre.';
  TeeMsg_WrongPassword       :='La contraseсa estб vacia. Por favor escriba su contraseсa o '+#13+
                               'pulse el botуn Obtener Contraseсa para recibirla por correo.';
  TeeMsg_WrongChartID        :='El nombre de grбfico estб vacio. Por favor escriba un nombre de grбfico para '+
                               'identificarlo en la Galeria Web.';

  TeeMsg_CannotObtainPassword:='No es posible conectar para obtener su contraseсa.';
  TeeMsg_PasswordSent        :='Se ha enviado la Contraseсa a su direcciуn de Correo.';
  TeeMsg_Congrats            :='Felicidades.'+#13+'Ha sido incluido el base de datos de usuarios de '+
                              'la galeria de grбficos Web.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Subiendo %s a la galeria Web...';
  TeeMsg_Uploaded       :='%s ha sido cargado en la galeria Web.';

  TeeMsg_TitleEditor         :='Editor de Tнtulo';
  TeeMsg_EnterValue          :='Entrar valor';
  TeeMsg_PointWidth          :='Ancho';
  TeeMsg_PointHeight         :='Alto';

  TeeMsg_Position            :='Posiciуn: %d,%d';
  TeeMsg_Size                :='Tamaсo: %d x %d';

  TeeMsg_BetaWarning         :='Nota: '+
                              'Este Software es Pre-Release.'+#13+#13+
                              'Algunas funciones pueden ser incompletas o'+#13+
                              'eliminadas en la versiуn final del producto.'+#13+#13+
                              'Envienos preguntas y sugerencias en nuestro web:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='MAYU';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='DES';
  TeeMsg_SaveAs             :='Guardar como...';
  TeeMsg_ShouldClose        :='Por favor cierre y rearranque la aplicaciуn.';
  TeeMsg_Table              :='Tabla';
  TeeMsg_Query              :='Consulta';
end;

begin
  SetGalicianConstants;
  TeeSetGalician;

  if TeeGalicianLanguage.IndexOf('NEW USING WIZARD')=-1 then
  with TeeGalicianLanguage do
    Text:=Text+#13+
    'NEW USING WIZARD=Nuevo usando Asistente'#13+
    'OPEN=Abrir'+#13+
    'SAVE AS=Guardar como'#13+
    'SAVE AS...=Guardar como...'#13+
    'REOPEN=Reabrir'#13+
    'ABOUT=Acerca de'+#13+
    'PROPERTIES=Propiedades'+#13+
    'CHART TOOLS=Herramientas'+#13+
    'HELP INDEX=Indice de la Ayuda'+#13+
    'WHAT''S THIS ?=Quй es esto?'+#13+
    'VIEW=Ver'+#13+
    'STATUS BAR=Barra de estado'+#13+
    'SERIES LIST=Lista de Series'#13+
    'GALLERY=Galerнa'+#13+
    'TOOLBARS=Barras de Herramientas'#13+
    'PAGE=Pбgina'#13+
    'AS TAB=Como tapeta'#13+
    'AS WINDOW=Como ventana'#13+
    'HIDE=Ocultar'#13+
    'WEB CHARTS GALLERY=Galerнa de Grбficos en Web'#13+
    'UPDATE VERSION=Actualizar versiуn'#13+
    'TEXT MODE=Modo Texto'#13+
    'TEECHART WEB=Web de TeeChart'#13+
    'ONLINE SUPPORT=Soporte en lнnea'#13+
    'EXIT=Salir'#13+
    'SEND BY E-MAIL=Enviar por Correo'#13+
    'TEXT LABELS=Etiquetas'#13+
    'X VALUES=Valores X'#13+
    'DUPLICATE=Duplicar'#13+
    'SELECT ALL=Seleccionar Todas'#13+
    'MOVE UP=Mover Arriba'#13+
    'MOVE DOWN=Mover Abajo'#13+
    'HIDE SERIES LIST=Ocultar Lista'#13+
    'VIEW 3D=Ver en 3D'#13+
    'AUTO SIZE=Tamaсo Autom.'#13+
    'ADD ANNOTATION=Aсadir Anotaciуn'#13+
    'ENABLE ZOOM=Permitir Zoom'#13+
    'ENABLE SCROLL=Permitir Desplazamiento'#13+
    'DRAW LINES=Dibujar Lineas'#13+
    'SHOW HINTS=Ver Ayudas'#13+
    'COLOR EACH POINT=Colorear puntos'#13+
    'SHOW AT LEGEND=Ver en Leyenda'#13+
    'SHOW SERIES MARKS=Ver Marcas en puntos'#13+
    'PROPERTY=Propiedad'#13+
    'MODIFIED=Modific.'#13+
    'WALL=Pared'#13+
    'SERIES MARKS=Marcas de Series'#13+
    'SIDE MARGINS=Margenes laterales'#13+
    'RIGHT SIDE=Lado derecho'#13+
    'ALIGN TO TOP=Alinear arriba'#13+
    'ALIGN TO BOTTOM=Alinear abajo'#13+
    'FONT COLOR=Color de Fuente'#13+
    'FONT NAME=Nombre de Fuente'#13+
    'FONT SIZE=Tamaсo de Fuente'#13+
    'BOLD=Negrita'#13+
    'ITALIC=Cursiva'#13+
    'UNDERLINE=Subrayado'#13+
    'STRIKE OUT=Tachado'#13+
    'LEFT JUSTIFY=Ajustar a la Izquierda'#13+
    'RIGHT JUSTIFY=Ajustar a la Derecha'#13+
    'INTER-CHAR SIZE=Espacio entre caracteres'#13+
    'HIDE INSPECTOR=Ocultar Inspector'#13+
    'SELECT=Selecciona'#13+
    'CUSTOM POSITION=Posiciуn cust.'#13+
    'AXIS LINE=Linea de Eje'+#13+
    'MINOR GRID=Rejilla menor'#13+
    'CAPS=MAYU'#13+
    'NUM=NUM'#13+
    'SCR=DES'#13+
    'YES=Sн'#13+
    'NO=No'#13+
    'CHECK-BOXES=Casillas'#13+
    'ANNOTATION=Anotaciуn'#13+
    'CONNECT TO STEEMA.COM TO UPDATE YOUR TEECHART OFFICE VERSION.=Conecte a Steema.com para actualizar su versiуn.'#13+
    'CURRENT VERSION=Versiуn actual'#13+
    'LATEST VERSION=Ultima versiуn'#13+
    'CONNECT=Conectar'#13+
    'UPDATE=Actualizar'#13+
    'HANDLES=Lбpiz'#13+
    'AXIS DIVIDER=Divisor de Ejes'#13+
    'DRAG POINT=Arrastrar puntos'#13+
    'PIE SLICES=Porciones de Pastel'#13+
    'DRAG STYLE=Estilo arrastre'#13+
    'TEECHART OFFICE OPTIONS=Opciones de TeeChart Office'#13+
    'LANGUAGE=Lenguaje'#13+
    'RED=Rojo'#13+
    'GREEN=Verde'#13+
    'BLUE=Azul'#13+
    'WHITE=Blanco'#13+
    'YELLOW=Amarillo'#13+
    'BLACK=Negro'#13+
    'SILVER=Plata'#13+
    'DKGRAY=Gris oscuro'#13+
    'BTNFACE=Gris'#13+
    'GRAY SCALE VISUAL=Grises visual'#13+
    'INVERTED GRAY SCALE=Grises Invertidos'#13+
    'LEFT WALL=Pared Izquierda'#13+
    'BOTTOM WALL=Pared Inferior'#13+
    'RIGHT WALL=Pared Derecha'#13+
    'BACK WALL=Pared Trasera'#13+
    'STAIRS INVERTED=Escalera Inv.'#13+
    'FORMATTING=Formato'#13+
    'FLOATING POINT=Decimal'#13+
    'DATE-TIME=Fecha / Hora'#13+
    'CHOOSE AN OPTION=Escoja una opciуn'#13+
    'IMPORTING FROM WEB: %S=Importando del web: %s'#13+
    'LOAD CHART FROM WEB ADDRESS=Cargar grбfico de Web'#13+
    'BROWSE THE TEECHART GALLERY AT WWW.STEEMA.COM=Ver la Galerнa de Grбficos en www.Steema.com'#13+
    'GO !=Ir !'#13+
    'UPLOAD !=Subir !'#13+
    'UPLOAD CURRENT CHART TO WEB GALLERY=Subir su Grбfico a la Galerнa en el Web'#13+
    'TEECHART OFFICE WEB GALLERY=Galerнa de Grбficos en el Web'#13+
    'YOUR NAME=Su Nombre'#13+
    'YOUR E-MAIL=Su e-Mail'#13+
    'PASSWORD=Contraseсa'#13+
    'OBTAIN PASSWORD=Obtener Contraseсa'#13+
    'CHART NAME=Nombre Grбfico'#13+
    'FIRST=Primera'#13+
    'PRIOR=Anterior'#13+
    'NEXT=Siguiente'#13+
    'LAST=Ultima'#13+
    'CREATE NEW DATASET=Crear nueva Tabla o Consulta'#13+
    'DATASET STYLE=Tipo de Base de Datos'#13+
    'SQL QUERY=Consulta SQL'#13+
    'FROM=Desde'#13+
    'TO=Hasta'#13+
    'STEP=Cada'#13+
    'VALUE=Valor'#13+
    'EXCEL FILE=Archivo Excel'#13+
    'WORKSHEET=Libro'#13+
    'VALUES RANGE=Rango Valores'#13+
    'LABELS RANGE=Rango Textos'#13+
    'FOCUS=Resaltar'#13+
    'EXPLODE=Expandir'#13+
    'AUTOSIZE=Tamaсo Auto.'#13+
    'AXIS 2=Eje 2'
    ;
end;

Procedure TeeOfficeCatalan;

Procedure SetCatalanConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Selecciona';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Obrir';
  TeeMsg_New                 :='Nou';
  TeeMsg_ImportingWeb        :='Important del Web: %s';
  TeeMsg_Annotation          :='Anotaciу';
  TeeMsg_Modified            :='Modificat';

  TeeMsg_Next                :='&Seguent >';
  TeeMsg_OK                  :='Aceptar';
  TeeMsg_Close               :='Tancar';
  TeeMsg_Go                  :='&Anar !';
  TeeMsg_Upload              :='&Pujar !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='Ja tй l''ъltima versiу.';
  TeeMsg_ClickToUpdateVersion:='Premi Actualitzar per rebre la versiу actualitzada.';
  TeeMsg_UpdateButton        :='&Actualitza...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Seleccionar carpeta';
  TeeMsg_EmailNotValid       :='L''adreзa de Correu no йs correcte.';
  TeeMsg_NameNotValid        :='Si us plau escrigui el seu Nom.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                               'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                               'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='La Clau s''ha enviat a la seva adreзa de Correu.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Editor de Tнtol';
  TeeMsg_EnterValue          :='Entrar valor';
  TeeMsg_PointWidth          :='Ample';
  TeeMsg_PointHeight         :='Alt';

  TeeMsg_Position            :='Posiciу: %d,%d';
  TeeMsg_Size                :='Tamany: %d x %d';

  TeeMsg_BetaWarning         :='Nota: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='MAJU';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='DES';
  TeeMsg_SaveAs             :='Guardar com...';

  TeeMsg_ShouldClose        :='Si us plau tanqui i tornir a arrencar el programari.';
  TeeMsg_Table              :='Taula';
  TeeMsg_Query              :='Consulta';
end;

begin
  SetCatalanConstants;
  TeeSetCatalan;

  if TeeLanguage.IndexOfName('NEW USING WIZARD')=-1 then
  with TeeCatalanLanguage do
    Text:=Text+#13+
    'NEW USING WIZARD=Nou amb Asistent'#13+
    'OPEN=Obrir'+#13+
    'SAVE AS=Guardar com'#13+
    'SAVE AS...=Guardar com...'#13+
    'REOPEN=Reobrir'#13+
    'ABOUT=A propуsit de'+#13+
    'PROPERTIES=Propietats'+#13+
    'CHART TOOLS=Eines'+#13+
    'HELP INDEX=Index de l''Ajuda'+#13+
    'WHAT''S THIS ?=Quй йs aixт?'+#13+
    'VIEW=Veure'+#13+
    'STATUS BAR=Barra d''estat'+#13+
    'SERIES LIST=Llista de Series'#13+
    'GALLERY=Galerнa'+#13+
    'TOOLBARS=Barres d''Eines'#13+
    'PAGE=Pаgina'#13+
    'AS TAB=Com tapeta'#13+
    'AS WINDOW=Com finestre'#13+
    'HIDE=Ocultar'#13+
    'WEB CHARTS GALLERY=Galerнa de Grбfics al Web'#13+
    'UPDATE VERSION=Actualitzar versiу'#13+
    'TEXT MODE=Modus Texte'#13+
    'TEECHART WEB=Web de TeeChart'#13+
    'ONLINE SUPPORT=Suport en lнnea'#13+
    'EXIT=Sortir'#13+
    'SEND BY E-MAIL=Enviar per Correu'#13+
    'TEXT LABELS=Etiquetes'#13+
    'X VALUES=Valors X'#13+
    'DUPLICATE=Duplicar'#13+
    'SELECT ALL=Seleccionar Totes'#13+
    'MOVE UP=Moure a dalt'#13+
    'MOVE DOWN=Moure a baix'#13+
    'HIDE SERIES LIST=Ocultar Llista'#13+
    'VIEW 3D=Veure en 3D'#13+
    'AUTO SIZE=Tamany Autom.'#13+
    'ADD ANNOTATION=Afegir Anotaciу'#13+
    'ENABLE ZOOM=Permetre Zoom'#13+
    'ENABLE SCROLL=Permetre Desplazament'#13+
    'DRAW LINES=Dibuixar Linees'#13+
    'SHOW HINTS=Veure Ajudes'#13+
    'COLOR EACH POINT=Colorejar punts'#13+
    'SHOW AT LEGEND=Veure a Legenda'#13+
    'SHOW SERIES MARKS=Veure Marques a punts'#13+
    'PROPERTY=Propietat'#13+
    'MODIFIED=Modificat'#13+
    'WALL=Paret'#13+
    'SERIES MARKS=Marques de Series'#13+
    'SIDE MARGINS=Marges laterals'#13+
    'RIGHT SIDE=Costat dret'#13+
    'ALIGN TO TOP=Alinear a dalt'#13+
    'ALIGN TO BOTTOM=Alinear a baix'#13+
    'FONT COLOR=Color de Font'#13+
    'FONT NAME=Nom de Font'#13+
    'FONT SIZE=Tamany de Font'#13+
    'BOLD=Negreta'#13+
    'ITALIC=Cursiva'#13+
    'UNDERLINE=Subrallat'#13+
    'STRIKE OUT=Taxat'#13+
    'LEFT JUSTIFY=Ajustar a la Esquerra'#13+
    'RIGHT JUSTIFY=Ajustar a la Dreta'#13+
    'INTER-CHAR SIZE=Espai entre caracters'#13+
    'HIDE INSPECTOR=Ocultar Inspector'#13+
    'SELECT=Selecciona'#13+
    'CUSTOM POSITION=Posiciу person.'#13+
    'AXIS LINE=Linea d''Eix'+#13+
    'MINOR GRID=Rejilla menor'#13+
    'CAPS=MAJU'#13+
    'NUM=NUM'#13+
    'SCR=DES'#13+
    'YES=Sн'#13+
    'NO=No'#13+
    'CHECK-BOXES=Casillas'#13+
    'ANNOTATION=Anotaciу'#13+
    'CONNECT TO STEEMA.COM TO UPDATE YOUR TEECHART OFFICE VERSION.=Conecti a Steema.com per actualitzar la versiу.'#13+
    'CURRENT VERSION=Versiу actual'#13+
    'LATEST VERSION=Ultima versiу'#13+
    'CONNECT=Conectar'#13+
    'UPDATE=Actualitzar'#13+
    'HANDLES=Llбpis'#13+
    'AXIS DIVIDER=Divisor d''Eixos'#13+
    'DRAG POINT=Arrastrar punts'#13+
    'PIE SLICES=Porcions de Pastel'#13+
    'DRAG STYLE=Estil arrastre'#13+
    'TEECHART OFFICE OPTIONS=Opcions de TeeChart Office'#13+
    'LANGUAGE=Llenguatje'#13+
    'RED=Vermell'#13+
    'GREEN=Verd'#13+
    'BLUE=Blau'#13+
    'WHITE=Blanco'#13+
    'YELLOW=Groc'#13+
    'BLACK=Negre'#13+
    'SILVER=Plata'#13+
    'DKGRAY=Gris fosc'#13+
    'BTNFACE=Gris'#13+
    'GRAY SCALE VISUAL=Grisos visual'#13+
    'INVERTED GRAY SCALE=Grisos Invertits'#13+
    'LEFT WALL=Paret Esquerra'#13+
    'BOTTOM WALL=Paret Inferior'#13+
    'RIGHT WALL=Paret Dreta'#13+
    'BACK WALL=Paret Darrera'#13+
    'STAIRS INVERTED=Escala Inv.'#13+
    'FORMATTING=Format'#13+
    'FLOATING POINT=Decimal'#13+
    'DATE-TIME=Data / Hora'#13+
    'CHOOSE AN OPTION=Escolli una opciу'+#13+
    'IMPORTING FROM WEB: %S=Agafant del web: %s'#13+
    'LOAD CHART FROM WEB ADDRESS=Agafar grбfic del Web'#13+
    'BROWSE THE TEECHART GALLERY AT WWW.STEEMA.COM=Veure la Galerнa de Grаfics a www.Steema.com'#13+
    'GO !=Anar !'#13+
    'UPLOAD !=Pujar !'#13+
    'UPLOAD CURRENT CHART TO WEB GALLERY=Pujar el seu Grаfic a la Galerнa al Web'#13+
    'TEECHART OFFICE WEB GALLERY=Galerнa de Grаfics al Web'#13+
    'YOUR NAME=El seu Nom'#13+
    'YOUR E-MAIL=El seu e-Mail'#13+
    'PASSWORD=Mot de clau'#13+
    'OBTAIN PASSWORD=Obtenir Clau'#13+
    'CHART NAME=Nom Grаfic'#13+
    'FIRST=Primera'#13+
    'PRIOR=Anterior'#13+
    'NEXT=Seguent'#13+
    'LAST=Ultima'#13+
    'CREATE NEW DATASET=Crear nova Taula o Consulta'#13+
    'DATASET STYLE=Tipus de Base de Dades'#13+
    'SQL QUERY=Consulta SQL'#13+
    'FROM=Desde'#13+
    'TO=Fins'#13+
    'STEP=Cada'#13+
    'VALUE=Valor'#13+
    'EXCEL FILE=Arxiu Excel'#13+
    'WORKSHEET=Llibre'#13+
    'VALUES RANGE=Rang Valors'#13+
    'LABELS RANGE=Rang Textes'#13+
    'FOCUS=Resaltar'#13+
    'EXPLODE=Expandir';
end;

Procedure TeeOfficeGerman;

Procedure SetGermanConstants;
begin
  TeeMsg_ZoomInstructions    :='Ziehen Sie die Maus nach rechts unten fьr Zoom.';
  TeeMsg_ScrollInstructions  :='Ziehen Sie die Maus, um die Chartinhalte zu srollen.';
  TeeMsg_DrawLineInstructions:='Ziehen Sie die Maus, um Linien zu zeichnen, auszuwдhlen und zu bewegen.';

  TeeMsg_SureToDeleteDataSet :='Soll der Datensatz wirklich gelцscht werden?';
  TeeMsg_Select              :='Auswдhlen'; 
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Цffnen';
  TeeMsg_New                 :='Neu'; 
  TeeMsg_ImportingWeb        :='Aus dem Web importieren: %s'; 
  TeeMsg_Annotation          :='Kommentar';
  TeeMsg_Modified            :='Modifiziert'; 
 
  TeeMsg_Next                :='&Nдchster>'; 
  TeeMsg_OK                  :='OK'; 
  TeeMsg_Close               :='SchlieЯen'; 
  TeeMsg_Go                  :='&Go !'; 
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Kann nicht verbinden, um aktuelle Version zu erhalten.' 
                                +#13+'Fehler: %d %s'; 
 
  TeeMsg_CannotGetNewVersion :='Kann aktuelle Version nicht herunterladen.'+#13+'Fehler: %d %s'; 
 
  TeeMsg_WrongVersion        :='Falsche Version erhalten.'; 
  TeeMsg_HasLatestVersion    :='Sie besitzen bereits die letzte Version.';
  TeeMsg_ClickToUpdateVersion:='Klicken Sie die Schaltflдche ''Update'', um die letzt Version zu erhalten.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Falscher File der Version empfangen.';
  TeeMsg_VersionReceived     :='Letzte Version empfangen. Klicken Sie OK zur Installation.';

  TeeMsg_SelectFolder        :='Ordner auswдhlen';
  TeeMsg_EmailNotValid       :='Email-Adresse ist nicht korrekt.';
  TeeMsg_NameNotValid        :='Ihr Name ist leer. Bitte geben Sie Ihren Namen an.';
  TeeMsg_WrongPassword       :='PaЯwort ist leer. Bitte geben Sie Ihr PaЯwort an oder'
                                +#13+'klicken Sie auf ''PaЯwort erhalten'', um es als e-mail zu empfangen.';
  TeeMsg_WrongChartID        :='Chartname ist leer. Bitte geben Sie einen Chartnamen an, um ihn '+' in der Datenbank der Web-Galerie zu identifizieren.';
 
  TeeMsg_CannotObtainPassword:='Kann nicht verbinden, um Ihr PaЯwort zu erhalten.'; 
  TeeMsg_PasswordSent        :='Ihr PaЯwort wurde an Ihre  e-mail Adresse gesendet.';
  TeeMsg_Congrats            :='Gratulation.'+#13+'Sie stehen in der Anwender-Datenbank der TeeChart Office'+'Web Charts-Galerie.'+#13+TeeMsg_PasswordSent;
 
  TeeMsg_UploadingWeb        :='Speichern von %s in die Web Galerie...'; 
  TeeMsg_Uploaded            :='%s wurde in die Web Galerie gespeichert.';

  TeeMsg_TitleEditor         :='Titel Editor'; 
  TeeMsg_EnterValue          :='Wert eingeben';
  TeeMsg_PointWidth          :='Breite';
  TeeMsg_PointHeight         :='Hцhe'; 
 
  TeeMsg_Position            :='Position: %d,%d'; 
  TeeMsg_Size                :='GrцЯe: %d x %d'; 

  TeeMsg_BetaWarning         :='Achtung: '+'Das ist eine Pre-Release Software.'+#13+#13+
                               'Einige Features kцnnen unvollstдndig oder'+#13+
                               ' in der spдteren Produkt-Version entfernt sein.'+#13+#13+
                               'Geben Sie Probleme und Vorschlдge in unsere Website:'+#13+#13+
                               'www.steema.com';
 
  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Speichern unter...';
  TeeMsg_ShouldClose        :='Bitte schlieЯen und starten Sie TeeChart Office neu.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetGermanConstants;

  if TeeGermanLanguage=nil then
  begin
    TeeCreateGerman;
    with TeeGermanLanguage do
    Text:=Text+#13+
    'NEW USING WIZARD=Neuer Assistent'#13+
    'OPEN=Цffnen'+#13+
    'SAVE AS=Speichern unter'#13+
    'REOPEN=Wiederherstellen'#13+
    'ABOUT=Ьber'+#13+
    'PROPERTIES=Eigenschaft'+#13+
    'CHART TOOLS=Werkzeuge'+#13+
    'HELP INDEX=Hilfe Index'+#13+
    'WHAT''S THIS ?=Was ist das?'+#13+
    'VIEW=Sehen'+#13+
    'STATUS BAR=Statusbalken'+#13+
    'SERIES LIST=Liste der Reihen'#13+
    'GALLERY=Galerie'+#13+
    'TOOLBARS=Toolbox'#13+
    'PAGE=Seite'#13+
    'AS TAB=Als Register'#13+
    'AS WINDOW=Als Fenster'#13+
    'HIDE=Verbergen'#13+
    'WEB CHARTS GALLERY=Web Charts Galerie'#13+
    'UPDATE VERSION=Version aktualisieren'#13+
    'TEXT MODE=Textmodus'#13+
    'TEECHART WEB=TeeChart Web'#13+
    'ONLINE SUPPORT=Online Support'#13+
    'EXIT=Verlassen'#13+
    'SEND BY E-MAIL=Als E-mail senden'#13+
    'TEXT LABELS=Text Labels'#13+
    'X VALUES=X Werte'#13+
    'DUPLICATE=Dublizieren'#13+
    'SELECT ALL=Alles auswдhlen'#13+
    'MOVE UP=Nach oben bewegen'#13+
    'MOVE DOWN=Nach unten bewegen'#13+
    'HIDE SERIES LIST=Reihenliste verbergen'#13+
    'VIEW 3D=3D Ansicht'#13+
    'AUTO SIZE=Autom. GrцЯe'#13+
    'ADD ANNOTATION=Kommentar hinzufьgen'#13+
    'ENABLE ZOOM=Zoom erlauben'#13+
    'ENABLE SCROLL=Scroll erlauben'#13+
    'DRAW LINES=Linien zeichnen'#13+
    'SHOW HINTS=Hinweise anzeigen'#13+
    'COLOR EACH POINT=Jeder Punkt farbig'#13+
    'SHOW AT LEGEND=In Legende anzeigen'#13+
    'SHOW SERIES MARKS=ReihenMarks anzeigen'#13+
    'PROPERTY=Eigenschaft'#13+
    'MODIFIED=Verдndert'#13+
    'WALL=Wand'#13+
    'SERIES MARKS=ReihenMarks'#13+
    'SIDE MARGINS=Randabstдnde'#13+
    'RIGHT SIDE=Rechte Seite'#13+
    'ALIGN TO TOP=Obere Ausrichtung'#13+
    'ALIGN TO BOTTOM=Untere Ausrichtung'#13+
    'FONT COLOR=Schriftfarbe'#13+
    'FONT NAME=Schriftname'#13+
    'FONT SIZE=SchriftgrцЯe'#13+
    'BOLD=Fett'#13+
    'ITALIC=Kursiv'#13+
    'UNDERLINE=Unterstrichen'#13+
    'STRIKE OUT=Durchgestrichen'#13+
    'LEFT JUSTIFY=Linksbьndig'#13+
    'RIGHT JUSTIFY=Rechsbьndig'#13+
    'INTER-CHAR SIZE=Abstand zwischen Buchstaben'#13+
    'HIDE INSPECTOR=Inspector verbergen'#13+
    'SELECT=Auswдhlen'#13+
    'CUSTOM POSITION=Benutzerdef. Position'#13+
    'AXIS LINE=Achslinie'+#13+
    'MINOR GRID=Untergitter'#13+
    'CAPS=GroЯbuchstabe'#13+
    'NUM=NUM'#13+
    'SCR=SCR'#13+
    'YES=Ja'#13+
    'NO=Nein'#13+
    'CHECK-BOXES=Kontrollkдstchen'#13+
    'ANNOTATION=Kommentar'#13+
    'CONNECT TO STEEMA.COM TO UPDATE YOUR TEECHART OFFICE VERSION.=Verbinden mit Steema.com zur Aktualisierung ihrer TeeChart Office Version.'#13+
    'CURRENT VERSION=Aktuelle Version'#13+
    'LATEST VERSION=Letzte Version'#13+
    'CONNECT=Verbinden'#13+
    'UPDATE=Aktualisieren'#13+
    'HANDLES=Lбpiz'#13+
    'AXIS DIVIDER=Achsteiler'#13+
    'DRAG POINT=Punkte ziehen'#13+
    'PIE SLICES=Kreisscheiben'#13+
    'DRAG STYLE=Stil ziehen'#13+
    'TEECHART OFFICE OPTIONS=TeeChart Office Optionen'#13+
    'LANGUAGE=Sprache'#13+
    'RED=Rot'#13+
    'GREEN=Green'#13+
    'BLUE=Blau'#13+
    'WHITE=WeiЯ'#13+
    'YELLOW=Gelb'#13+
    'BLACK=Schwarz'#13+
    'SILVER=Silber'#13+
    'DKGRAY=Dunkelgrau'#13+
    'BTNFACE=Grau'#13+
    'GRAY SCALE VISUAL=Graustufen'#13+
    'INVERTED GRAY SCALE=Inverse Graustufen'#13+
    'LEFT WALL=Linke Wand'#13+
    'BOTTOM WALL=Untere Wand'#13+
    'RIGHT WALL=Rechte Wand'#13+
    'BACK WALL=Hintere Wand'#13+
    'STAIRS INVERTED=Inv. Treppen'#13+
    'FORMATTING=Formatieren'#13+
    'FLOATING POINT=Dezimal'#13+
    'DATE-TIME=Datum/Uhrzeit'#13+
    'CHOOSE AN OPTION=Option auswдhlen'#13+
    'IMPORTING FROM WEB: %S=Aus dem Web importieren: %s'#13+
    'LOAD CHART FROM WEB ADDRESS=Chart aus Web-Adresse laden'#13+
    'BROWSE THE TEECHART GALLERY AT WWW.STEEMA.COM=TeeChart Galerie unter www.Steema.com durchsuchen'#13+
    'GO !=Los !'#13+
    'UPLOAD !=Hochladen !'#13+
    'UPLOAD CURRENT CHART TO WEB GALLERY=Aktuellen Chart zur Web-Galerie hochladen'#13+
    'TEECHART OFFICE WEB GALLERY=TeeChart Office Web Galerie'#13+
    'YOUR NAME=Ihr Name'#13+
    'YOUR E-MAIL=Ihre E-mail'#13+
    'PASSWORD=PaЯwort'#13+
    'OBTAIN PASSWORD=PaЯwort erhalten'#13+
    'CHART NAME=Chart-Name'#13
    ;
  end;
  TeeSetGerman;
end;

Procedure SetFrenchConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

Procedure TeeOfficeFrench;
begin
  SetFrenchConstants;

  if TeeFrenchLanguage=nil then
  begin
    TeeCreateFrench;
    with TeeFrenchLanguage do ;
  end;
  TeeSetFrench;
end;

Procedure SetBrazilConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

Procedure TeeOfficeBrazil;
begin
  SetBrazilConstants;

  if TeeBrazilLanguage=nil then
  begin
    TeeCreateBrazil;
    with TeeBrazilLanguage do ;
  end;
  TeeSetBrazil;
end;

Procedure TeeOfficeDanish;

Procedure SetDanishConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetDanishConstants;

  if TeeDanishLanguage=nil then
  begin
    TeeCreateDanish;
    with TeeDanishLanguage do ;
  end;

  TeeSetDanish;
end;

Procedure TeeOfficeDutch;

Procedure SetDutchConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetDutchConstants;

  if TeeDutchLanguage=nil then
  begin
    TeeCreateDutch;
    with TeeDutchLanguage do ;
  end;

  TeeSetDutch;
end;

Procedure TeeOfficeSwedish;

Procedure SetSwedishConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mus till hцger-botten fцr att zooma. Till vдnster-upp fцr att zooma ut.';
  TeeMsg_ScrollInstructions  :='Drag mus fцr att skrolla kartans innehеll.';
  TeeMsg_DrawLineInstructions:='Drag mus fцr att rita, vдlja och flytta linjer.';

  TeeMsg_SureToDeleteDataSet :='Дr du sдker pе att du vill radera data set?';
  TeeMsg_Select              :='Vдlj';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Цppna';
  TeeMsg_New                 :='Nytt';
  TeeMsg_ImportingWeb        :='Importera frеn Web: %s';
  TeeMsg_Annotation          :='Kommentar';
  TeeMsg_Modified            :='Modifierad';

  TeeMsg_Next                :='&Nдsta >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Stдng';
  TeeMsg_Go                  :='&Kцr !';
  TeeMsg_Upload              :='&Ladda upp!';

  TeeMsg_CannotGetVersion    :='Kan inte koppla upp fцr att erhеlla aktuell version.'+#13+
                              'Fel: %d %s';

  TeeMsg_CannotGetNewVersion :='Kan inte ladda ner aktuell version.'+#13+
                              'Fel: %d %s';

  TeeMsg_WrongVersion        :='Erhеllet version nummer дr fel.';
  TeeMsg_HasLatestVersion    :='Du har redan senaste versionen.';
  TeeMsg_ClickToUpdateVersion:='Klicka Uppdatera fцr att erhеlla senaste versionen.';
  TeeMsg_UpdateButton        :='&Uppdatera...';
  TeeMsg_WrongZip            :='Fel version fil erhеllen.';
  TeeMsg_VersionReceived     :='Senaste versionen erhеllen. Klicka OK fцr att installera.';

  TeeMsg_SelectFolder        :='Vдlj mapp';
  TeeMsg_EmailNotValid       :='Email adress дr inte korrekt.';
  TeeMsg_NameNotValid        :='Ditt namn дr tomt. Skriv in ditt namn.';
  TeeMsg_WrongPassword       :='Lцsenord дr tomt. Skriv in ditt lцsenord eller klicka Erhеll Lцsenord fцr att erhеlla det med email';
  TeeMsg_WrongChartID        :='Kart namn дr tomt. Skriv in ett namn fцr att identifiera karta i Web galleriets data bas';

  TeeMsg_CannotObtainPassword:='Kan inte koppla upp fцr att erhеlla ditt lцsenord.';
  TeeMsg_PasswordSent        :='Ditt lцsenord har skickats till din email adress.';
  TeeMsg_Congrats            :='Gratulerar.'+#13+'Du har blivit inkluderad i TeeChart Office '+
                              'Web Charts Galleri anvдndar data bas.';


  TeeMsg_UploadingWeb        :='Laddar upp till Web galleriet...';
  TeeMsg_Uploaded            :='%s har blivit uppladdat till Web Galleriet.';

  TeeMsg_TitleEditor         :='Titel Editor';
  TeeMsg_EnterValue          :='Skriv in vдrde';
  TeeMsg_PointWidth          :='Bredd';
  TeeMsg_PointHeight         :='Hцjd';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Storlek: %d x %d';

  TeeMsg_BetaWarning         :='Kommentar: '+
                              'Detta дr beta mjukvara.'+#13+#13+
                              'Vissa egenskaper kan vara inkompletta eller borttagna i den slutliga produktversionen'+#13+
                              'Skicka problem och fцrslag till vеr Web plats:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Spara som...';
  TeeMsg_ShouldClose        :='Stдng och starta om TeeTreeOffice.';

  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetSwedishConstants;

  if TeeSwedishLanguage=nil then
  begin
    TeeCreateSwedish;
    with TeeSwedishLanguage do ;
  end;

  TeeSetSwedish;
end;

Procedure TeeOfficeChinese;

Procedure SetChineseConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetChineseConstants;

  if TeeChineseLanguage=nil then
  begin
    TeeCreateChinese;
    with TeeChineseLanguage do ;
  end;

  TeeSetChinese;
end;

Procedure TeeOfficeChineseSimp;

Procedure SetChineseSimpConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetChineseSimpConstants;

  if TeeChineseSimpLanguage=nil then
  begin
    TeeCreateChineseSimp;
    with TeeChineseSimpLanguage do ;
  end;

  TeeSetChineseSimp;
end;

Procedure TeeOfficePortuguese;

Procedure SetPortugueseConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';
  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetPortugueseConstants;

  if TeePortugueseLanguage=nil then
  begin
    TeeCreatePortuguese;
    with TeePortugueseLanguage do ;
  end;

  TeeSetPortuguese;
end;

Procedure TeeOfficeRussian;

Procedure SetRussianConstants;
begin
  TeeMsg_ZoomInstructions    :='Передвиньте мышь вправо вниз для увеличения. Влево вверх для уменьшения.';
  TeeMsg_ScrollInstructions  :='Передвиньте мышь для прокрутки содержимого диаграммы.';
  TeeMsg_DrawLineInstructions:='Передвиньте мышь для рисования, выделения и перемещения линий.';

  TeeMsg_SureToDeleteDataSet :='Вы действительно хотите удалить данные?';
  TeeMsg_Select              :='Выделить';
  TeeMsg_EMail               :='"Электронная почта';
  TeeMsg_Open                :='Открыть';
  TeeMsg_New                 :='Новый';
  TeeMsg_ImportingWeb        :='Вставить из Интернета: %s';
  TeeMsg_Annotation          :='Комментарий';
  TeeMsg_Modified            :='Изменено';

  TeeMsg_Next                :='&Следующий >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Закрыть';
  TeeMsg_Go                  :='&Вперед !';
  TeeMsg_Upload              :='&Загрузить !';

  TeeMsg_CannotGetVersion    :='Невозможно найти существующую версию.'+#13+
                              'Ошибка: %d %s';

  TeeMsg_CannotGetNewVersion :='Невозможно получить существующую версию.'+#13+
                              'Ошибка: %d %s';

  TeeMsg_WrongVersion        :='получен неправильный номер версии.';
  TeeMsg_HasLatestVersion    :='Вы уже имеете последнюю версию.';
  TeeMsg_ClickToUpdateVersion:='Нажмите кнопку Обновить для получения последней версии.';
  TeeMsg_UpdateButton        :='&Обновление...';
  TeeMsg_WrongZip            :='Принят файл неправильной версии.';
  TeeMsg_VersionReceived     :='Последняя версия получена. Нажмите Ok для установки.';

  TeeMsg_SelectFolder        :='Выбор папки';
  TeeMsg_EmailNotValid       :='Неправильный адрес электронной почты.';
  TeeMsg_NameNotValid        :='Поле вашего имени пусто. Пожалуйста, введите Ваше имя.';
  TeeMsg_WrongPassword       :='Поле пароля пусто. Пожалуйста, введите пароль или '+#13+
                              'нажмите кнопку Получить пароль для получения пароля по электронной почте.';
  TeeMsg_WrongChartID        :='Имя диаграммы пусто. Пожалуйста, введите имя диаграммы для '+
                              'идентификации в базе данных Web Gallery.';

  TeeMsg_CannotObtainPassword:='Невозможно подключиться к сети для получения вашего пароля.';
  TeeMsg_PasswordSent        :='Ваш паролб отослан на ваш адрес электронной почты.';
  TeeMsg_Congrats            :='Поздравляем.'+#13+'Вы включены в пользовательскую базу данных TeeChart Office '+
                              'Web Charts Gallery.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Загрузка %s в Web Gallery...';
  TeeMsg_Uploaded            :='%s загружено в Web Gallery.';

  TeeMsg_TitleEditor         :='Редактор названия';

  TeeMsg_EnterValue          :='Введите значение';
  TeeMsg_PointWidth          :='Ширина';
  TeeMsg_PointHeight         :='Высота';

  TeeMsg_Position            :='Положение: %d,%d';
  TeeMsg_Size                :='Размер: %d x %d';

  TeeMsg_BetaWarning         :='Внимание: '+
                              'Это не полностью готовое программное обеспечение.'+#13+#13+
                              'Нокоторые возможности могут быть неполными или'+#13+
                              'вовсе исключены из финальной версии программы.'+#13+#13+
                              'Вопросы и пожелания направляйте на наш сайт:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Сохранить как...';
  TeeMsg_ShouldClose        :='Пожалуйста, перезапустите TeeChartOffice.';
  TeeMsg_Table              :='Таблица';
  TeeMsg_Query              :='Запрос';
end;

begin
  SetRussianConstants;
  TeeSetRussian;

  if TeeRussianLanguage.IndexOf('NEW USING WIZARD')=-1 then
  with TeeRussianLanguage do
    Text:=Text+#13+
    'NEW USING WIZARD=Новый Мастер'#13+
    'OPEN=Открыть'+#13+
    'SAVE AS=Сохранить'#13+
    'SAVE AS...=Сохранить как...'#13+
    'REOPEN=Открыть вновь'#13+
    'ABOUT=О программе'+#13+
    'PROPERTIES=Свойства'+#13+
    'CHART TOOLS=Инструменты'+#13+
    'HELP INDEX=Указатель'+#13+
    'WHAT''S THIS ?=Что это?'+#13+
    'VIEW=Вид'+#13+
    'STATUS BAR=Строка статуса'+#13+
    'SERIES LIST=Список Последовательностей'#13+
    'GALLERY=Галерея'+#13+
    'TOOLBARS=Панель инструментов'#13+
    'PAGE=Станица'#13+
    'AS TAB=Как таблица'#13+
    'AS WINDOW=Как окно'#13+
    'HIDE=Скрыть'#13+
    'WEB CHARTS GALLERY=Диаграммы WEB Gallery'#13+
    'UPDATE VERSION=Обновить'#13+
    'TEXT MODE=Текстовый режим'#13+
    'TEECHART WEB=Диаграмма из Интернета'#13+
    'ONLINE SUPPORT=Поддержка'#13+
    'EXIT=Выход'#13+
    'SEND BY E-MAIL=Отослать по электронной почте'#13+
    'TEXT LABELS=Метки'#13+
    'X VALUES=Значения по X'#13+
    'DUPLICATE=Дублировать'#13+
    'SELECT ALL=Seleccionar Todas'#13+
    'MOVE UP=Вверх'#13+
    'MOVE DOWN=Вниз'#13+
    'HIDE SERIES LIST=Скрыть список последовательностей'#13+
    'VIEW 3D=Трёхмерный вид'#13+
    'AUTO SIZE=Автомасштаб'#13+
    'ADD ANNOTATION=Добать пометку'#13+
    'ENABLE ZOOM=Разрешить увеличение'#13+
    'ENABLE SCROLL=Резрешить прокрутку'#13+
    'DRAW LINES=Рисовать линии'#13+
    'SHOW HINTS=Показывать подсказки'#13+
    'COLOR EACH POINT=Цветные точки'#13+
    'SHOW AT LEGEND=Показывать в легенде'#13+
    'SHOW SERIES MARKS=Показывать метки последовательности'#13+
    'PROPERTY=Свойства'#13+
    'MODIFIED=Изменен'#13+
    'WALL=Граница'#13+
    'SERIES MARKS=Метки последовательности'#13+
    'SIDE MARGINS=Края'#13+
    'RIGHT SIDE=Правая сторона'#13+
    'ALIGN TO TOP=Расположить в центре'#13+
    'ALIGN TO BOTTOM=Расположить снизу'#13+
    'FONT COLOR=Цвет шрифта'#13+
    'FONT NAME=Шрифт'#13+
    'FONT SIZE=Размер шрифта'#13+
    'BOLD=Жирный'#13+
    'ITALIC=Наклонный'#13+
    'UNDERLINE=Подчеркнутый'#13+
    'STRIKE OUT=Зачеркнутый'#13+
    'LEFT JUSTIFY=Выравнивание по левому краю'#13+
    'RIGHT JUSTIFY=Выравнивание по правому краю'#13+
    'INTER-CHAR SIZE=Моноширинный'#13+
    'HIDE INSPECTOR=Скрыть Инспектора'#13+
    'SELECT=Выделить'#13+
    'CUSTOM POSITION=Произвольное положение'#13+
    'AXIS LINE=Линия оси'+#13+
    'MINOR GRID=Убывающая решетка'#13+
    'CAPS=CAPS'#13+
    'NUM=NUM'#13+
    'SCR=SCR'#13+
    'YES=Да'#13+
    'NO=Нет'#13+
    'CHECK-BOXES=Галочка'#13+
    'ANNOTATION=Пометка'#13+
    'CONNECT TO STEEMA.COM TO UPDATE THIS SOFTWARE.=Соединиться со Steema.com для обновления программы.'#13+
    'CURRENT VERSION=Текущая версия'#13+
    'LATEST VERSION=Последняя версия'#13+
    'CONNECT=Соединение'#13+
    'UPDATE=Обновление'#13+
    'HANDLES=Указатели'#13+
    'AXIS DIVIDER=Делитель оси'#13+
    'PIE SLICES=Секторы'#13+
    'DRAG STYLE=Перетащить стиль'#13+
    'TEECHART OFFICE OPTIONS=Настройки TeeChart Office'#13+
    'LANGUAGE=Язык'#13+
    'RED=Красный'#13+
    'GREEN=Зеленый'#13+
    'BLUE=Синий'#13+
    'WHITE=Белый'#13+
    'YELLOW=Желтый'#13+
    'BLACK=Черный'#13+
    'SILVER=Серебреный'#13+
    'DKGRAY=Темно серый'#13+
    'BTNFACE=Поверхность кнопки'#13+
    'GRAY SCALE VISUAL=Градации серого'#13+
    'INVERTED GRAY SCALE=Инв. градации серого'#13+
    'LEFT WALL=Левая граница'#13+
    'BOTTOM WALL=Левая граница'#13+
    'RIGHT WALL=Правая граница'#13+
    'BACK WALL=Задняя граница'#13+
    'STAIRS INVERTED=Инв. градиент'#13+
    'FORMATTING=Форматирование'#13+
    'FLOATING POINT=Плав. точка'#13+
    'DATE-TIME=Дата-время'#13+
    'CHOOSE AN OPTION=Выберите опции'#13+
    'IMPORTING FROM WEB: %S=Импортировать из Интернета: %s'#13+
    'LOAD CHART FROM WEB ADDRESS=Загрузить с адреса:'#13+
    'BROWSE THE TEECHART GALLERY AT WWW.STEEMA.COM=Просмотр WEB GALLERY на WWW.STEEMA.COM'#13+
    'GO !=Вперед !'#13+
    'UPLOAD !=Загрузить !'#13+
    'UPLOAD CURRENT CHART TO WEB GALLERY=Загрузить текущиую диаграмму в Web Gallery '#13+
    'TEECHART OFFICE WEB GALLERY=Web Gallery TeeChart Office'#13+
    'YOUR NAME=Ваше имя'#13+
    'YOUR E-MAIL=Ваш адрес электронной почты'#13+
    'PASSWORD=Пароль'#13+
    'OBTAIN PASSWORD=Получить пароль'#13+
    'CHART NAME=Название диаграммы'#13+
    'FIRST=Первый'#13+
    'PRIOR=Предыдущий'#13+
    'NEXT=Следующий'#13+
    'LAST=Последний'#13+
    'CREATE NEW DATASET=Создать новый набор данных'#13+
    'DATASET STYLE=Стиль набора данных'#13+
    'SQL QUERY=SQL запрос'#13+
    'FROM=От'#13+
    'TO=До'#13+
    'STEP=Шаг'#13+
    'VALUE=Значение'#13+
    'EXCEL FILE=Файл Excel'#13+
    'WORKSHEET=Лист'#13+
    'VALUES RANGE=Диапазон значений'#13+
    'LABELS RANGE=Диапазон меток'#13+
    'FOCUS=Фокус'#13+
    'EXPLODE=Растянуть'#13+
    'AUTOSIZE=Авторазмер'#13+
    'AXIS 2=Ось 2';
end;

Procedure TeeOfficeItalian;

Procedure SetItalianConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetItalianConstants;

  if TeeItalianLanguage=nil then
  begin
    TeeCreateItalian;
    with TeeItalianLanguage do ;
  end;

  TeeSetItalian;
end;

Procedure TeeOfficeNorwegian;

Procedure SetNorwegianConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetNorwegianConstants;

  if TeeNorwegianLanguage=nil then
  begin
    TeeCreateNorwegian;
    with TeeNorwegianLanguage do ;
  end;

  TeeSetNorwegian;
end;

Procedure TeeOfficeJapanese;

Procedure SetJapaneseConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetJapaneseConstants;

  if TeeJapaneseLanguage=nil then
  begin
    TeeCreateJapanese;
    with TeeJapaneseLanguage do ;
  end;

  TeeSetJapanese;
end;

Procedure TeeOfficePolish;

Procedure SetPolishConstants;
begin
  TeeMsg_ZoomInstructions    :='Przesuс myszkк do gуry w lewo aby powiкkszyж, a do doіu w prawo aby zmniejszyж.';
  TeeMsg_ScrollInstructions  :='Przesuс myszkк aby przewin№ж zawartoњж wykresu.';
  TeeMsg_DrawLineInstructions:='Przesuс myszkк aby rysowaж, wybieraж i przesuwaж linie.';

  TeeMsg_SureToDeleteDataSet :='Jesteњ pewien, їe chcesz usun№ж џrуdіo danych?';
  TeeMsg_Select              :='Wybierz';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Otwуrz';
  TeeMsg_New                 :='Nowy';
  TeeMsg_ImportingWeb        :='Import z sieci: %s';
  TeeMsg_Annotation          :='Notatka';
  TeeMsg_Modified            :='Zmodyfikowany';

  TeeMsg_Next                :='&Dalej >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Zamknij';
  TeeMsg_Go                  :='&Wykonaj !';
  TeeMsg_Upload              :='W&yњlij !';

  TeeMsg_CannotGetVersion    :='Nie moїna pobraж nowej wersji.'+#13+
                              'Bі№d: %d %s';

  TeeMsg_CannotGetNewVersion :='Nie moїna њci№gn№ж beї№cej wersji.'+#13+
                              'Bі№d: %d %s';

  TeeMsg_WrongVersion        :='Odebrano nieprawidіowy numer wersji.';
  TeeMsg_HasLatestVersion    :='Masz juї najnowsz№ wersjк.';
  TeeMsg_ClickToUpdateVersion:='Kliknij klawisz Odњwieї aby pobraж najnowsz№ wersjк.';
  TeeMsg_UpdateButton        :='&Odњwieї...';
  TeeMsg_WrongZip            :='Odebrano nieprawidіow№ wersjк.';
  TeeMsg_VersionReceived     :='Odebrano najnowsz№ wersjк. Kliknij OK aby zainstalowaж.';

  TeeMsg_SelectFolder        :='Wybierz folder';
  TeeMsg_EmailNotValid       :='Nieprawidіowy adres internetowy.';
  TeeMsg_NameNotValid        :='Brak identyfikatora. Podaj swуj identyfikator.';
  TeeMsg_WrongPassword       :='Brak hasіa. Podaj swoje hasіo lub '+#13+
                              'kliknij Pobierz Hasіo aby je odebraж przez pocztк.';
  TeeMsg_WrongChartID        :='Brak nazwy wykresu. Podaj nazwк wykresu aby '+
                              'go identyfikowaж w galerii sieciowej.';

  TeeMsg_CannotObtainPassword:='Nie moїna siк poі№czyж aby odebraж hasіo.';
  TeeMsg_PasswordSent        :='Hasіo zostaіo ci wysіane na adres email.';
  TeeMsg_Congrats            :='Gratulacje.'+#13+'Zostaіeњ wprowadzony do bazy galerii TeeChart '+
                              'sieciowej bazy wykresуw.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Wysyіanie %s Galerii Wykresуw...';
  TeeMsg_Uploaded            :='%s zostaі wysі№ny do Galerii Wykresуw.';

  TeeMsg_TitleEditor         :='Edytor tytuіu';
  TeeMsg_EnterValue          :='Podaj wartoњж';
  TeeMsg_PointWidth          :='Szerokoњж';
  TeeMsg_PointHeight         :='Wysokoњж';

  TeeMsg_Position            :='Pozycja: %d,%d';
  TeeMsg_Size                :='Rozmiar: %d x %d';

  TeeMsg_BetaWarning         :='Notatka: '+
                              'To jest wczesna wersja programu.'+#13+#13+
                              'Niektуre moїliwoњci mag№ byж niekompletne lub'+#13+
                              'zostan№ usuniкte w wersji finalnej.'+#13+#13+
                              'Informuj nas o problemach i sugestiach na naszej stronie:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Zapisz jako...';
  TeeMsg_ShouldClose        :='Zamknij i uruchom ponownie Biuro TeeTree.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetPolishConstants;
  TeeSetPolish;

  if TeeLanguage.IndexOfName('NEW USING WIZARD')=-1 then
  with TeePolishLanguage do
  Text:=Text+
    'FLOWCHART=Wykresy'#13+
    'INSERT=Wstawianie'#13+
    'NODES=Wкzіy'#13+
    'DESIGN=Projekt'#13+
    'PREVIEW=Podgl№d'#13+
    'ABOUT TEETREE=O TeeTree'#13+
    'EDITOR TIPS=Porady dla edytora'#13+
    'TEETREE WEB SITE=Strona TeeTree'#13+
    'LINK NODES=Poі№czone wкzіy'#13+
    'PRUNE NODES=Rozі№czone wкzіy'#13+
    'CLIP TEXT=Obszar tekstu'#13+
    'SHADOW COLOR=Kolor cienia'#13+
    'NEW CHILD=Nowy potomek'#13+
    'NEW BROTHER=Nowy brat'#13+
    'NEW ROOT=Nowy korzeс'#13+
    'NEW PARENT=Nowy przodek'#13+
    'CONNECTIONS=Poі№czenia'#13+
    'IMAGES=Obrazki'#13+
    'CROSS BOXES=Rozszerzone obszary'#13+
    'EDITOR TABS=Edytor odstкpуw'#13+
    'SHAPE TABS=Edytor ksztaіtуw'#13+
    'RULERS=Linijki'#13+
    'TOOLBAR=Pasek narzкdzi'#13+
    'FONT TOOLBAR=Pasek czcionek'#13+
    'BORDER TOOLBAR=Pasek ramek'#13+
    'NODE TREE=Ukіad wкzіуw'#13+
    'CUT=Wytnij'#13+
    'PASTE=Wklej'#13+
    'SEARCH=Szukaj'#13+
    'ALIGN TO GRID=Wyrуwnaj do siatki'#13+
    'IMPORT=Import'#13+
    'NEW TREE=Nowe drzewo'#13+
    'PRINT TREE=Drukuj drzewo'#13+
    'ZOOM IN=Powieksz'#13+
    'ZOOM OUT=Pomniejsz'#13+
    'CONNECT NODES=Poі№cz wкzіy'#13+
    'ADD CHILD=Dodaj potomka'#13+
    'ADD BROTHER=Dodaj brata'#13+
    'PRUNE=Rozі№cz'#13+
    'BRING TO FRONT=Przesuс na wierzch'#13+
    'SEND TO BACK=Przesuс pod spуd'#13+
    'ADD NEW ROOT=Dodaj nowy korzeс'#13+
    'SHOW NAMES=Pokazuj nazwy'#13+
    'ALIGN TO LEFT=Wyrуwnaj do lewej'#13+
    'AUTO SCROLL=Automat. przewijanie'#13+
    'BORDER STYLE=Styl ramki'#13+
    'BORDER COLOR=Kolor ramki'#13+
    'BORDER WIDTH=Gruboњж ramki'#13+
    'DESIGN MODE=Tryb projektowania'#13+
    'BUFFERED DISPLAY=Buforowanie wyњwietlania'#13+
    'PRINT PANEL=Drukuj panel'#13+
    'ZOOM FROM CENTER=Powiкksz od њrodka'#13+
    'CROSS BOX=Krzyїyki'#13+
    'SIGN PEN=Znacznik'#13+
    'MODE=Tryb'#13+
    'STRETCHED=Rozci№gaj'#13+
    'ALIGN=Wyrуwnanie'#13+
    'MOUSE=Mysz'#13+
    'ALLOW ZOOM=Pozwуl powiкkszaж'#13+
    'HOTTRACK=Њledzenie'#13+
    'MOUSE WHEEL=Pokrкtіo myszki'#13+
    'SELECT NODES=Wybierz wкzіy'#13+
    'SCROLL VERT.=Przesuw pionowy'#13+
    'SCROLL HORIZ.=Przesuw poziomy'#13+
    'TEXT COLOR=Kolor tekstu'#13+
    'SCROLL TO VIEW=Przesuс na widok'#13+
    'UNFOCUSED COLOR=Kolor nieaktywny'#13+
    'UNFOCUSED BORDER=Ramka nieaktywna'#13+
    'ALLOW DELETE=Pozwуl usuwaж'#13+
    'SINGLE SELECTION=Pojedynczy wybуr'#13+
    'SCROLL BARS=Paski przesuwu'#13+
    'GRID VISIBLE=Siatka widoczna'#13+
    'SNAP TO GRID=Wyrуwnaj do siatki'#13+
    'SHOW RULERS=Pokaї linijki'#13+
    'INTERCHAR SPACING=Odstкp liter'#13+
    'VERT. ALIGN=Wyrуwnanie pionowe'#13+
    'ARROW FROM=Start strzaіki'#13+
    'ARROW TO=Koniec strzaіki'#13+
    'SIDES=Strony'#13+
    'CURVE=Krzywa'#13+
    'CHILDREN CONNECTIONS=Poі№czenia'#13+
    'CROSS-BOX=Krzyїyk'#13+
    'HORIZONTAL ALIGNMENT=Wyrуwnanie poziome'#13+
    'DEFAULT IMAGE=Domyњlny obrazek'#13+
    'HORIZONTAL SIZE=Rozmiar poziomy'#13+
    'VERTICAL SIZE=Rozmiar pionowy'#13+
    'MOVE HORIZ=Przesuw poziomy.'#13+
    'MOVE VERT=Przesuw pionowy'#13+
    'EDIT CONNECTION=Edycja poіaczeс'#13+
    'DELETE CONNECTION=Usuс poі№czenia'#13+
    'ADD NEW POINT=Dodaj punkt'#13+
    'DELETE POINT=Usuс punkt'#13+
    'FIXED=Staіy'
    ;
end;

Procedure TeeOfficeSlovene;

Procedure SetSloveneConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetSloveneConstants;

  if TeeSloveneLanguage=nil then
  begin
    TeeCreateSlovene;
    with TeeSloveneLanguage do ;
  end;

  TeeSetSlovene;
end;

Procedure TeeOfficeTurkish;

Procedure SetTurkishConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';
  TeeMsg_ShouldClose        :='Please close and restart the application.';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetTurkishConstants;

  if TeeTurkishLanguage=nil then
  begin
    TeeCreateTurkish;
    with TeeTurkishLanguage do ;
  end;

  TeeSetTurkish;
end;

Procedure TeeOfficeHungarian;

Procedure SetHungarianConstants;
begin
  TeeMsg_ZoomInstructions    :='Drag mouse to right-bottom to zoom. To left-top to unzoom.';
  TeeMsg_ScrollInstructions  :='Drag mouse to scroll Chart contents.';
  TeeMsg_DrawLineInstructions:='Drag mouse to draw, select and move lines.';

  TeeMsg_SureToDeleteDataSet :='Are you sure to delete DataSet?';
  TeeMsg_Select              :='Select';
  TeeMsg_EMail               :='e-mail';
  TeeMsg_Open                :='Open';
  TeeMsg_New                 :='New';
  TeeMsg_ImportingWeb        :='Importing from Web: %s';
  TeeMsg_Annotation          :='Annotation';
  TeeMsg_Modified            :='Modified';

  TeeMsg_Next                :='&Next >';
  TeeMsg_OK                  :='OK';
  TeeMsg_Close               :='Close';
  TeeMsg_Go                  :='&Go !';
  TeeMsg_Upload              :='&Upload !';

  TeeMsg_CannotGetVersion    :='Cannot connect to obtain current version.'+#13+
                              'Error: %d %s';

  TeeMsg_CannotGetNewVersion :='Cannot download current version.'+#13+
                              'Error: %d %s';

  TeeMsg_WrongVersion        :='Wrong version number received.';
  TeeMsg_HasLatestVersion    :='You already have the latest version.';
  TeeMsg_ClickToUpdateVersion:='Click the Update button to receive the latest version.';
  TeeMsg_UpdateButton        :='&Update...';
  TeeMsg_WrongZip            :='Wrong version file received.';
  TeeMsg_VersionReceived     :='Latest version received. Click Ok to Install.';

  TeeMsg_SelectFolder        :='Select Folder';
  TeeMsg_EmailNotValid       :='Email address is not correct.';
  TeeMsg_NameNotValid        :='Your Name is empty. Please type your name.';
  TeeMsg_WrongPassword       :='Password is empty. Please type your password or '+#13+
                              'click the Obtain Password button to receive it by e-mail.';
  TeeMsg_WrongChartID        :='Chart name is empty. Please type a Chart name to '+
                              'identify it at the Web Gallery database.';

  TeeMsg_CannotObtainPassword:='Cannot connect to obtain your Password.';
  TeeMsg_PasswordSent        :='Your Password has been sent to your email address.';
  TeeMsg_Congrats            :='Congratulations.'+#13+'You have been included in TeeChart Office '+
                              'Web Charts Gallery user database.'+#13+
                              TeeMsg_PasswordSent;

  TeeMsg_UploadingWeb        :='Uploading %s to Web Gallery...';
  TeeMsg_Uploaded            :='%s has been uploaded to Web Gallery.';

  TeeMsg_TitleEditor         :='Title Editor';
  TeeMsg_EnterValue          :='Enter value';
  TeeMsg_PointWidth          :='Width';
  TeeMsg_PointHeight         :='Height';

  TeeMsg_Position            :='Position: %d,%d';
  TeeMsg_Size                :='Size: %d x %d';

  TeeMsg_BetaWarning         :='Note: '+
                              'This is Pre-Release Software.'+#13+#13+
                              'Some features might be incomplete or'+#13+
                              'removed in the final product version.'+#13+#13+
                              'Submit problems and suggestions at our web site:'+#13+#13+
                              'www.steema.com';

  TeeMsg_Caps               :='CAPS';
  TeeMsg_Num                :='NUM';
  TeeMsg_SCR                :='SCR';
  TeeMsg_SaveAs             :='Save as...';

  { pending }
  TeeMsg_Table              :='Table';
  TeeMsg_Query              :='Query';
end;

begin
  SetHungarianConstants;

  if TeeHungarianLanguage=nil then
  begin
    TeeCreateHungarian;
    with TeeHungarianLanguage do ;
  end;

  TeeSetHungarian;
end;
     
initialization
  SetEnglishConstants;
end.
