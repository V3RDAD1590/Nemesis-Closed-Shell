@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Aureus
rem  AUREUS keygen as the rotonic line of a gateway.
rem  A local instrument: it makes a site key, reads one back, and checks one at the gate.
rem  Langue de l'écran : français, au sens du TLFi (CNRTL).
rem  Pure cmd. certutil makes the hash. The ring (16 cells, taps B400) picks a line of KGT.clos;
rem  that line moves the places of the matrix. The ring then moves each sign of the text.
rem
rem  Notices          AU0001 table read      AU0002 line picked     AU0003 key R made
rem                   AU0004 key file written   AU0005 key files listed   AU0006 hostname file written
rem  Gate             AU0010 verified        AU0011 refused         AU0012 no key file
rem  BugmazeNet       AU0020 sector file read   AU0021 forwarded   AU0022 no seat
rem                   AU0023 the gateway holds the key   AU0024 sector files listed
rem  Errors           AU0101 empty entry     AU0102 no hash         AU0103 sign outside alphabet
rem                   AU0104 key R form      AU0105 serie form      AU0106 KGT.clos missing or short
rem                   AU0107 site name       AU0108 key file holds no R or no serie
rem                   AU0109 no hostname file in the site's directory
rem
rem  BugmazeNet waveform. Clossys writes the sector files (Console: bugmaze): DXoXXXX,
rem  one line per site seated in that sector:  number  seat  site.  A site has its seat already; R only
rem  confirms that the visitor is forwarded to it. The gateway asks for R only when it holds no key
rem  file for the site; it then reads the serie from the hostname file in the site's own directory,
rem  and R has to read the site's

set "OCP="
for /f "tokens=2 delims=:" %%a in ('chcp') do set "OCP=%%a"
if defined OCP set "OCP=%OCP: =%"
if defined OCP set "OCP=%OCP:.=%"
chcp 65001 >nul

set "AB= ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789.,-_:/@"
set "HEX=0123456789ABCDEF"
set "TICK=s=(s>>1)^(-(s&1)&46080)"
set "T8=%TICK%,%TICK%,%TICK%,%TICK%,%TICK%,%TICK%,%TICK%,%TICK%"
set "KGT=KGT.clos"
set "XC=s^=c"
set "RULE=. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
set "ESC="
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
rem  the width of every page, in columns. Change it here only.
set "COLS=110"

set "PAD=                       "
set "BAR=══════════════════════════════════════════════════════════════"
set "pre1=                          ┌ "
set "pre2=   x → λ x (1 - x)   =   ─┤ "
set "pre3=                          └ "
set "TAG=                                               la clé du savoir"

rem ---------------------------------------------------------------- the pages
rem  Principal / Avancé / Sécurité / Exitar, as on a BIOS. Each page has its own menu.
:main
call :size 24
set "ms=box"
set "mh="
set "mt=                                                    Aureus"
set "mq=Exitar"
set "mn=5"
set "m1= Principal      l'instrument, sa table, ses notices           "
set "m2= Avancé         encoder et décoder sur la matrice             "
set "m3= Sécurité       les clés, les fichiers clé, la porte          "
set "m4= BugmazeNet     les secteurs, le siège, le renvoi             "
set "m5= Exitar         sortir du programme                           "
call :pick
if !sel!==1 goto p_main
if !sel!==2 goto p_adv
if !sel!==3 goto p_sec
if !sel!==4 goto p_bug
if !sel!==5 goto p_quit
goto quit

rem ---------------------------------------------------------------- Principal : the header and the equation
:p_main
call :size 20
set "bk=p_main"
set "ms=eq"
set "mh=1"
set "mt=                                             Aureus  -  Principal"
set "mq=Retour "
set "mn=3"
set "m1= Configuration  l'instrument, sa table, son anneau            "
set "m2= Notices        les codes AU et leur sens                     "
set "m3= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_conf
if !sel!==2 goto do_codes
goto main

:do_conf
call :size 15
cls
echo(                                           Aureus  -  Configuration
echo.
set "kt=absente"
if exist "%KGT%" set "kt=présente"
set "kn=0"
for /f %%C in ('dir /b key_* 2^>nul ^| find /c /v ""') do set "kn=%%C"
echo   Instrument . . . . . . . . . . . . : local, aucun réseau
echo   Table des places . . . . . . . . . : %KGT%, !kt!
echo   Anneau . . . . . . . . . . . . . . : 16 cellules, prises B400
echo   Alphabet . . . . . . . . . . . . . : 70 signes
echo   Langue . . . . . . . . . . . . . . : CNRTL/TLFi
echo   Fichiers clé . . . . . . . . . . . : !kn!
echo.
echo   Naviguer . . . . . . . . . . . . . : ↑ haut    ↓ bas    (ou W S)
echo   Choisir  . . . . . . . . . . . . . : Entrée             (ou X)
echo   Retour, sortir . . . . . . . . . . : Échap              (ou Q)
goto back

:do_codes
call :size 28
cls
echo.
echo(                                              Aureus  -  Notices
echo.
echo   AU0001 . . . . . : table des places lue
echo   AU0002 . . . . . : ligne choisie dans la table
echo   AU0003 . . . . . : clé R faite
echo   AU0004 . . . . . : fichier clé écrit
echo   AU0005 . . . . . : fichiers clé listés
echo   AU0006 . . . . . : fichier hostname écrit
echo   AU0010 . . . . . : vérifié, la porte s'ouvre
echo   AU0011 . . . . . : refusé, le site n'est pas interrogé
echo   AU0012 . . . . . : aucun fichier clé, le visiteur apporte la clé
echo   AU0020 . . . . . : fichier secteur lu
echo   AU0021 . . . . . : renvoyé, de la passerelle au siège du site
echo   AU0022 . . . . . : aucun siège sur le réseau pour ce site
echo   AU0023 . . . . . : la passerelle tient la clé, aucune clé demandée
echo   AU0024 . . . . . : fichiers secteur listés
echo   AU0101 . . . . . : entrée vide
echo   AU0102 . . . . . : aucun hachage
echo   AU0103 . . . . . : signe hors de l'alphabet
echo   AU0104 . . . . . : forme de la clé R
echo   AU0105 . . . . . : forme de la série
echo   AU0106 . . . . . : table des places absente ou ligne courte
echo   AU0107 . . . . . : nom de site
echo   AU0108 . . . . . : fichier clé incomplet
echo   AU0109 . . . . . : aucun fichier hostname dans le dossier du site
goto back

rem ---------------------------------------------------------------- Exitar
:p_quit
call :size 23
set "ms=box"
set "mh="
set "mt=                                              Aureus  -  Exitar"
set "mq=Retour "
set "mn=2"
set "m1= Exitar         sortir d'Aureus                               "
set "m2= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto quit
goto main

:p_adv
call :size 23
set "bk=p_adv"
set "ms=box"
set "mh="
set "mt=                                              Aureus  -  Avancé"
set "mq=Retour "
set "mn=3"
set "m1= Encoder        faire la clé R et la série d'un texte         "
set "m2= Décoder        relire une série avec sa clé R                "
set "m3= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_encode
if !sel!==2 goto do_decode
goto main

:p_sec
call :size 23
set "bk=p_sec"
set "ms=box"
set "mh="
set "mt=                                             Aureus  -  Sécurité"
set "mq=Retour "
set "mn=4"
set "m1= Faire la clé   écrire le fichier clé d'un site               "
set "m2= Porte          vérifier une clé présentée                    "
set "m3= Fichiers clé   lister les fichiers clé du dossier            "
set "m4= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_key
if !sel!==2 goto do_gate
if !sel!==3 goto do_list
goto main

rem ---------------------------------------------------------------- Avancé : encoder
:do_encode
call :work
call :askR
if defined err goto !err!
set "text="
set /p "text=Entrez le texte à encoder (Entrée = le site) : "
if not defined text set "text=!site!"
set text=!text:"=!
if not defined text goto e_empty
call :places
if defined err goto e_kgt
call :encode
if defined err goto e_char
echo.
echo RÉSULTAT
echo %RULE%
echo.
echo Clé R : !num!/!den!
echo.
echo Série :
echo !serie!
call :show
echo.
echo Conservez la clé R avec la série pour pouvoir décoder.
echo R est la ligne rationnelle du site. Qui tient R passe sa porte.
goto back

rem ---------------------------------------------------------------- Avancé : décoder
:do_decode
call :work
set "serie="
set /p "serie=Entrez la série : "
if not defined serie goto e_empty
set "key="
set /p "key=Entrez la clé R : "
if not defined key goto e_empty
call :splitkey
if defined err goto e_key
echo.
call :places
if defined err goto e_kgt
call :unserie
if defined bad goto e_rep
echo.
echo TEXTE DÉCODÉ
echo %RULE%
echo(!out!
call :show
goto back

rem ---------------------------------------------------------------- Sécurité : faire la clé d'un site
rem  the key file holds the serie of the site's own name; this is what the gate reads.
:do_key
call :work
call :askR
if defined err goto !err!
call :sitename
if not defined ok goto e_site
set "text=!site!"
call :places
if defined err goto e_kgt
call :encode
if defined err goto e_char
set "KF=key_!site!"
>"!KF!" echo site : !site!
>>"!KF!" echo R : !num!/!den!
>>"!KF!" echo serie : !serie!
>>"!KF!" echo fait : %date%
echo AU0004: fichier clé écrit : !KF!
rem  the hostname file, in the site's own directory: the serie and no R.
if not exist "!site!\" md "!site!" >nul 2>&1
>"!site!\hostname" echo serie : !serie!
if exist "!site!\hostname" echo AU0006: fichier hostname écrit : !site!\hostname
echo.
echo Clé R : !num!/!den!
echo.
echo Série : !serie!
goto back

rem ---------------------------------------------------------------- Sécurité : la porte
rem  the gateway reads the site's key file and checks the key the visitor presents.
:do_gate
call :work
set "site="
set /p "site=Entrez le site : "
if not defined site goto e_empty
call :sitename
if not defined ok goto e_site
set "KF=key_!site!"
if not exist "!KF!" (
  echo.
  echo AU0012: aucun fichier clé à la passerelle pour ce site : le visiteur doit apporter la clé
  goto back
)
set "fR="
set "serie="
for /f "usebackq tokens=1,* delims=:" %%A in ("!KF!") do (
  if "%%A"=="R " set "fR=%%B"
  if "%%A"=="serie " set "serie=%%B"
)
if not defined fR goto e_file
if not defined serie goto e_file
set "fR=!fR: =!"
set "serie=!serie: =!"
set "key="
set /p "key=Entrez la clé R présentée : "
if not defined key goto e_empty
call :splitkey
if defined err goto e_key
if not "!num!/!den!"=="!fR!" goto refused
echo.
call :places
if defined err goto e_kgt
call :unserie
if defined bad goto refused
if not "!out!"=="!site!" goto refused
echo.
echo !ESC![92mAU0010: VÉRIFIÉ - la porte s'ouvre, la connexion peut se faire!ESC![0m
goto back
:refused
echo.
echo !ESC![91mAU0011: REFUSÉ - le site n'est pas interrogé!ESC![0m
goto back

rem ---------------------------------------------------------------- Sécurité : les fichiers clé
:do_list
call :work
set "kn=0"
for /f "delims=" %%F in ('dir /b key_* 2^>nul') do (
  echo   %%F
  set /a "kn+=1"
)
echo.
echo AU0005: !kn! fichiers clé dans ce dossier
goto back

rem ---------------------------------------------------------------- BugmazeNet
:p_bug
call :size 23
set "bk=p_bug"
set "ms=box"
set "mh="
set "mt=                                            Aureus  -  BugmazeNet"
set "mq=Retour "
set "mn=3"
set "m1= Secteur        entrer dans le secteur d'un site              "
set "m2= Carte          lister les fichiers secteur du dossier        "
set "m3= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_sector
if !sel!==2 goto do_map
goto main

rem ---------------------------------------------------------------- BugmazeNet : le secteur d'un site, le renvoi
rem  the seat is read from the sector files; R only confirms the forwarding.
:do_sector
call :work
set "site="
set /p "site=Entrez le site : "
if not defined site goto e_empty
call :sitename
if not defined ok goto e_site
set "sec="
set "sn="
set "seat="
for %%F in (DXo*.clos) do (
  for /f "usebackq tokens=1-3" %%A in ("%%F") do (
    if /i "%%C"=="!site!" (
      set "sec=%%~nF"
      set "sn=%%A"
      set "seat=%%B"
    )
  )
)
if not defined sec (
  echo.
  echo AU0022: aucun siège sur le réseau pour ce site : il n'est dans aucun fichier secteur
  goto back
)
echo.
echo AU0020: fichier secteur lu : !sec!.clos
set "KF=key_!site!"
if exist "!KF!" (
  echo AU0023: la passerelle tient la clé de ce site : aucune clé n'est demandée
  goto bug_open
)
set "HN=!site!\hostname"
if not exist "!HN!" goto e_host
set "serie="
for /f "usebackq tokens=1,* delims=:" %%A in ("!HN!") do (
  if "%%A"=="serie " set "serie=%%B"
)
if not defined serie goto e_file
set "serie=!serie: =!"
set "key="
set /p "key=Entrez la clé R présentée : "
if not defined key goto e_empty
call :splitkey
if defined err goto e_key
echo.
call :places
if defined err goto e_kgt
call :unserie
if defined bad goto refused
if not "!out!"=="!site!" goto refused
:bug_open
echo.
for /l %%n in (1,1,3) do (
  echo Déchiffrement du fichier .clos
  echo Déchiffrement du fichier .clos.
  echo Déchiffrement du fichier .clos..
  echo Déchiffrement du fichier .clos...
  ping -n 2 127.1 >nul 2>nul
)
echo.
echo Bienvenue au secteur !sec!-!sn! de .clos
echo.
echo !ESC![92mAU0021: RENVOYÉ - 172.16.0.1 → !seat!!ESC![0m
goto back

rem ---------------------------------------------------------------- BugmazeNet : la carte
:do_map
call :work
set "kn=0"
for %%F in (DXo*.clos) do (
  set /a "kn+=1"
  for /f "usebackq tokens=1-2" %%A in ("%%F") do echo   %%~nF-%%A . . . . . : %%B
)
echo.
echo AU0024: !kn! fichiers secteur dans ce dossier
goto back

rem ---------------------------------------------------------------- errors
:e_empty
call :red "AU0101: entrée vide"
goto fail
:e_hash
call :red "AU0102: certutil n'a donné aucun hachage"
goto fail
:e_char
call :red "AU0103: un signe est hors de l'alphabet. Lettres, chiffres, espace . , - _ : / @"
goto fail
:e_key
call :red "AU0104: la clé R doit être numérateur/dénominateur, chiffres seulement"
goto fail
:e_rep
call :red "AU0105: la série doit être des places YYXX jointes par des deux-points"
goto fail
:e_kgt
call :red "AU0106: %KGT% manque à côté d'Aureus, ou une de ses lignes tient moins de 500 nombres"
goto fail
:e_site
call :red "AU0107: un nom de site est lettres, chiffres . - _ et 64 signes au plus"
goto fail
:e_file
call :red "AU0108: le fichier clé ne tient ni R ni série"
goto fail
:e_host
call :red "AU0109: aucun fichier hostname dans le dossier du site"
goto fail

:back
pause
goto !bk!
:fail
echo ......Program exits!
ping -n 3 127.1 >nul 2>nul
:quit
if defined OCP chcp %OCP% >nul
exit /b

rem ---------------------------------------------------------------- pick  mt mq mn m1.. -> sel (0 = Q)
:pick
set "sel=1"
:pick_loop
cls
<nul set /p "=!ESC![?25l"
if defined mh (
  call :header
) else (
  echo.
  echo.
  echo.
)
echo.
echo(!mt!
echo.
if "!ms!"=="eq" (
  for /l %%i in (1,1,3) do (
    if !sel!==%%i (
      echo(!pre%%i!!ESC![7m!m%%i!!ESC![0m
    ) else (
      echo(!pre%%i!!m%%i!
    )
  )
  echo.
) else (
  echo(!PAD!╔!BAR!╗
  for /l %%i in (1,1,!mn!) do (
    if !sel!==%%i (
      echo(!PAD!║!ESC![7m!m%%i!!ESC![0m║
    ) else (
      echo(!PAD!║!m%%i!║
    )
  )
  echo(!PAD!╚!BAR!╝
  set /a "fill=4-mn"
  for /l %%i in (1,1,!fill!) do echo.
  echo.
)
echo(!TAG!
rem  one key: 1 up, 2 down, 3 choose, 4 back. PowerShell reads the arrows; without it, W S X Q by choice.
powershell -NoProfile -Command "$k=[string][Console]::ReadKey($true).Key; if($k -in 'UpArrow','W'){exit 1}; if($k -in 'DownArrow','S'){exit 2}; if($k -in 'Enter','X'){exit 3}; if($k -in 'Escape','Q'){exit 4}; exit 0" 2>nul
set "k=!errorlevel!"
if !k! gtr 4 (
  choice /c WSXQ /n >nul
  set "k=!errorlevel!"
)
if !k!==1 set /a "sel=(sel+mn-2)%%mn+1"
if !k!==2 set /a "sel=sel%%mn+1"
if !k!==4 set "sel=0"
if !k! lss 3 goto pick_loop
<nul set /p "=!ESC![?25h"
exit /b

rem ---------------------------------------------------------------- work  a tall page for the work
:work
call :size 46
cls
echo.
echo(!mt!
echo.
exit /b

rem ---------------------------------------------------------------- size  lines -> the window fits the page
rem  "mode con" sizes the old console; Windows Terminal ignores it and obeys the escape instead.
:size
mode con cols=%COLS% lines=%~1 >nul 2>&1
chcp 65001 >nul
<nul set /p "=!ESC![8;%~1;%COLS%t"
exit /b

rem ---------------------------------------------------------------- askR  site, PGP number -> num den
:askR
set "err="
set "site="
set /p "site=Entrez le site : "
if not defined site (
  set "err=e_empty"
  exit /b
)
set "pgp="
set /p "pgp=Entrez le nombre PGP : "
if not defined pgp (
  set "err=e_empty"
  exit /b
)
set "HF=%TEMP%\aureus_%RANDOM%%RANDOM%.tmp"
>"!HF!" echo(!site!/!pgp!
set "h="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "!HF!" SHA256') do if not defined h set "h=%%H"
del "!HF!" >nul 2>&1
if defined h set "h=!h: =!"
if not defined h (
  set "err=e_hash"
  exit /b
)
if "!h:~63,1!"=="" (
  set "err=e_hash"
  exit /b
)
call :hex2dec "!h:~0,32!" num
call :hex2dec "!h:~32,32!" den
echo.
echo AU0003: la clé R est faite du site et du nombre PGP
exit /b

:red
echo.
echo !ESC![91m%~1!ESC![0m
exit /b

rem ---------------------------------------------------------------- header
:header
echo                                                      IPv4                  IPv6             IPv9
echo  Number of Addresses  . . . . . . . . . . . . . . . .4294967296 . . . . . .3.40282E+38  . . 1.15792E+77
echo  Addresses per square kilometer on Earth  . . . . . .8.41985355 . . . . . .6.6709E+29 . . . 2.26999E+68
echo  Addresses per square meter on Earth  . . . . . . . .0.00000841985355 . . .6.6709E+23 . . . 2.26999E+62
echo  Addresses per square millimeter on Earth . . . . . .0  . . . . . . . . . .6.6709E+17 . . . 2.26999E+56
echo  Addresses per atoms on Earth . . . . . . . . . . . .0  . . . . . . . . . .0  . . . . . . . 1.15792E+27
echo  Addresses per atoms in our Solar System  . . . . . .0  . . . . . . . . . .0  . . . . . . . 9.64934E+20
echo  Addresses per atoms in our Galaxy  . . . . . . . . .0  . . . . . . . . . .0  . . . . . . . 0.4824670385
echo  Addresses per atoms in the Universe  . . . . . . . .0  . . . . . . . . . .0  . . . . . . . 0.001157920892
exit /b

rem ---------------------------------------------------------------- sitename  -> ok
:sitename
set "ok=1"
if not "!site:~64,1!"=="" set "ok="
for /l %%n in (0,1,63) do (
  set "ch=!site:~%%n,1!"
  if defined ch (
    set "fl="
    for /l %%m in (1,1,62) do if "!AB:~%%m,1!"=="!ch!" set "fl=1"
    if "!ch!"=="." set "fl=1"
    if "!ch!"=="-" set "fl=1"
    if "!ch!"=="_" set "fl=1"
    if not defined fl set "ok="
  )
)
exit /b

rem ---------------------------------------------------------------- splitkey  key -> num den
:splitkey
set "err="
set "key=!key: =!"
set "num="
set "den="
for /f "tokens=1,2 delims=/" %%A in ("!key!") do (
  set "num=%%A"
  set "den=%%B"
)
if not defined num set "err=1"
if not defined den set "err=1"
if defined err exit /b
for /f "delims=0123456789" %%Z in ("!num!!den!") do set "err=1"
exit /b

rem ---------------------------------------------------------------- hex2dec  "32 hex digits"  name
rem  a number of 128 bits written out in decimal, made odd. Ten cells of four digits.
:hex2dec
set "hin=%~1"
for /l %%k in (0,1,9) do set "L%%k=0"
for /l %%n in (0,1,31) do (
  set /a "cy=0x!hin:~%%n,1!"
  for /l %%k in (0,1,9) do set /a "v=L%%k*16+cy, L%%k=v%%10000, cy=v/10000"
)
set /a "L0|=1"
set "o="
for /l %%k in (9,-1,0) do (
  if defined o (
    set "zp=0000!L%%k!"
    set "o=!o!!zp:~-4!"
  ) else (
    if not "!L%%k!"=="0" set "o=!L%%k!"
  )
)
set "%~2=!o!"
exit /b

rem ---------------------------------------------------------------- places  from num, den and KGT.clos
rem  the digits of R, four at a time, are fed to the ring. Where the ring stops picks a line of
rem  KGT.clos. The 500 numbers of that line, taken in pairs (n, n+245), move the 256 places.
:places
set "err="
if not exist "%KGT%" (
  set "err=1"
  exit /b
)
set "DG=!num!!den!00000000000000000000000000000000000000000000000000000000000000000000000000000000"
set "s=1"
for /l %%n in (0,1,19) do (
  set /a "q=%%n*4"
  for %%q in (!q!) do set /a "c=1!DG:~%%q,4!-10000"
  set /a "!XC!"
  if !s!==0 set "s=1"
  set /a "!T8!"
)
set "nl=0"
for /f %%C in ('type "%KGT%" ^| find /c /v ""') do set "nl=%%C"
if !nl! lss 1 (
  set "err=1"
  exit /b
)
echo AU0001: %KGT% lu, !nl! lignes
set /a "ln=s %% nl"
set "row="
call :readline !ln!
set "c=0"
for %%k in (!row!) do (
  set "k_!c!=%%k"
  set /a "c+=1"
)
if !c! lss 500 (
  set "err=1"
  exit /b
)
echo AU0002: la ligne !ln! sur !nl! déplace les places
for /l %%i in (0,1,255) do set "p_%%i=%%i"
for /l %%n in (0,1,254) do (
  set /a "i=255-%%n, m=%%n+245"
  for %%m in (!m!) do set /a "j=((k_%%n-10)*89+(k_%%m-10)) %% (i+1)"
  for %%a in (!i!) do for %%b in (!j!) do (
    set "sw=!p_%%a!"
    set "p_%%a=!p_%%b!"
    set "p_%%b=!sw!"
  )
)
for /l %%i in (0,1,255) do set "q_!p_%%i!=%%i"
exit /b

:readline
if "%~1"=="0" (
  for /f "usebackq delims=" %%L in ("%KGT%") do (
    set "row=%%L"
    goto rl_done
  )
) else (
  for /f "usebackq skip=%~1 delims=" %%L in ("%KGT%") do (
    set "row=%%L"
    goto rl_done
  )
)
:rl_done
exit /b

rem ---------------------------------------------------------------- encode  text -> serie
rem  a sign -> its number in the alphabet -> its place, moved on by the ring -> row, column.
:encode
set "err="
set "serie="
set "rest=!text!"
:enc_loop
if not defined rest goto enc_done
set "ch=!rest:~0,1!"
set "rest=!rest:~1!"
set "code="
for /l %%n in (0,1,69) do if "!AB:~%%n,1!"=="!ch!" set "code=%%n"
if not defined code (
  set "err=1"
  exit /b
)
set /a "!T8!"
for %%c in (!code!) do set /a "cell=(p_%%c+(s&255))&255, y=cell>>4, x=cell&15"
for %%a in (!y!) do for %%b in (!x!) do set "serie=!serie!:0!HEX:~%%a,1!0!HEX:~%%b,1!"
goto enc_loop
:enc_done
set "serie=!serie:~1!"
exit /b

rem ---------------------------------------------------------------- unserie  serie -> out
:unserie
set "out="
set "bad="
for /f "delims=0123456789ABCDEFabcdef: " %%Z in ("!serie!") do set "bad=1"
if defined bad exit /b
set "sr=!serie::= !"
for %%T in (!sr!) do (
  set "tk=%%T"
  if "!tk:~3,1!"=="" set "bad=1"
  if not "!tk:~4,1!"=="" set "bad=1"
  if not defined bad (
    set /a "!T8!"
    set /a "cell=((0x!tk:~0,2!*16+0x!tk:~2,2!)-(s&255))&255"
    for %%c in (!cell!) do set "code=!q_%%c!"
    if !code! lss 70 (
      for %%c in (!code!) do set "out=!out!!AB:~%%c,1!"
    ) else (
      set "out=!out!?"
    )
  )
)
exit /b

rem ---------------------------------------------------------------- show the matrix
:show
echo.
echo MATRICE 16x16:
echo ----------------------------------------------------------------------
for /l %%y in (0,1,15) do (
  set "line="
  for /l %%x in (0,1,15) do (
    set /a "v=%%y*16+%%x"
    for %%v in (!v!) do set /a "v=p_%%v"
    set /a "a=v>>4, b=v&15"
    for %%a in (!a!) do for %%b in (!b!) do set "line=!line! !HEX:~%%a,1!!HEX:~%%b,1!"
  )
  echo !line:~1!
)
echo ----------------------------------------------------------------------
exit /b@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Aureus
rem  AUREUS (sketch) - the rational line of a site, its matrix, and the serie of a text on it.
rem  A local instrument: it makes a site key, reads one back, and checks one at the gate.
rem  Langue de l'écran : français, au sens du TLFi (CNRTL).
rem  Pure cmd. certutil makes the hash. The ring (16 cells, taps B400) picks a line of KGT.clos;
rem  that line moves the places of the matrix. The ring then moves each sign of the text.
rem
rem  Notices          AU0001 table read      AU0002 line picked     AU0003 key R made
rem                   AU0004 key file written   AU0005 key files listed   AU0006 hostname file written
rem  Gate             AU0010 verified        AU0011 refused         AU0012 no key file
rem  BugmazeNet       AU0020 sector file read   AU0021 forwarded   AU0022 no seat
rem                   AU0023 the gateway holds the key   AU0024 sector files listed
rem  Errors           AU0101 empty entry     AU0102 no hash         AU0103 sign outside alphabet
rem                   AU0104 key R form      AU0105 serie form      AU0106 KGT.clos missing or short
rem                   AU0107 site name       AU0108 key file holds no R or no serie
rem                   AU0109 no hostname file in the site's directory
rem
rem  BugmazeNet (2 Dec 2026, a sketch). Clossys writes the sector files (Console: bugmaze): DXo6706.clos,
rem  one line per site seated in that sector:  number  seat  site.  A site has its seat already; R only
rem  confirms that the visitor is forwarded to it. The gateway asks for R only when it holds no key
rem  file for the site; it then reads the serie from the hostname file in the site's own directory,
rem  and R has to read the site's
rem  name back from it.

set "OCP="
for /f "tokens=2 delims=:" %%a in ('chcp') do set "OCP=%%a"
if defined OCP set "OCP=%OCP: =%"
if defined OCP set "OCP=%OCP:.=%"
chcp 65001 >nul

set "AB= ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789.,-_:/@"
set "HEX=0123456789ABCDEF"
set "TICK=s=(s>>1)^(-(s&1)&46080)"
set "T8=%TICK%,%TICK%,%TICK%,%TICK%,%TICK%,%TICK%,%TICK%,%TICK%"
set "KGT=KGT.clos"
set "XC=s^=c"
set "RULE=. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."
set "ESC="
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
rem  the width of every page, in columns. Change it here only.
set "COLS=110"

set "PAD=                       "
set "BAR=══════════════════════════════════════════════════════════════"
set "pre1=                          ┌ "
set "pre2=   x → λ x (1 - x)   =   ─┤ "
set "pre3=                          └ "
set "TAG=                                               la clé du savoir"

rem ---------------------------------------------------------------- the pages
rem  Principal / Avancé / Sécurité / Exitar, as on a BIOS. Each page has its own menu.
:main
call :size 24
set "ms=box"
set "mh="
set "mt=                                                    Aureus"
set "mq=Exitar"
set "mn=5"
set "m1= Principal      l'instrument, sa table, ses notices           "
set "m2= Avancé         encoder et décoder sur la matrice             "
set "m3= Sécurité       les clés, les fichiers clé, la porte          "
set "m4= BugmazeNet     les secteurs, le siège, le renvoi             "
set "m5= Exitar         sortir du programme                           "
call :pick
if !sel!==1 goto p_main
if !sel!==2 goto p_adv
if !sel!==3 goto p_sec
if !sel!==4 goto p_bug
if !sel!==5 goto p_quit
goto quit

rem ---------------------------------------------------------------- Principal : the header and the equation
:p_main
call :size 20
set "bk=p_main"
set "ms=eq"
set "mh=1"
set "mt=                                             Aureus  -  Principal"
set "mq=Retour "
set "mn=3"
set "m1= Configuration  l'instrument, sa table, son anneau            "
set "m2= Notices        les codes AU et leur sens                     "
set "m3= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_conf
if !sel!==2 goto do_codes
goto main

:do_conf
call :size 15
cls
echo(                                           Aureus  -  Configuration
echo.
set "kt=absente"
if exist "%KGT%" set "kt=présente"
set "kn=0"
for /f %%C in ('dir /b key_* 2^>nul ^| find /c /v ""') do set "kn=%%C"
echo   Instrument . . . . . . . . . . . . : local, aucun réseau
echo   Table des places . . . . . . . . . : %KGT%, !kt!
echo   Anneau . . . . . . . . . . . . . . : 16 cellules, prises B400
echo   Alphabet . . . . . . . . . . . . . : 70 signes
echo   Langue . . . . . . . . . . . . . . : CNRTL/TLFi
echo   Fichiers clé . . . . . . . . . . . : !kn!
echo.
echo   Naviguer . . . . . . . . . . . . . : ↑ haut    ↓ bas    (ou W S)
echo   Choisir  . . . . . . . . . . . . . : Entrée             (ou X)
echo   Retour, sortir . . . . . . . . . . : Échap              (ou Q)
goto back

:do_codes
call :size 28
cls
echo.
echo(                                              Aureus  -  Notices
echo.
echo   AU0001 . . . . . : table des places lue
echo   AU0002 . . . . . : ligne choisie dans la table
echo   AU0003 . . . . . : clé R faite
echo   AU0004 . . . . . : fichier clé écrit
echo   AU0005 . . . . . : fichiers clé listés
echo   AU0006 . . . . . : fichier hostname écrit
echo   AU0010 . . . . . : vérifié, la porte s'ouvre
echo   AU0011 . . . . . : refusé, le site n'est pas interrogé
echo   AU0012 . . . . . : aucun fichier clé, le visiteur apporte la clé
echo   AU0020 . . . . . : fichier secteur lu
echo   AU0021 . . . . . : renvoyé, de la passerelle au siège du site
echo   AU0022 . . . . . : aucun siège sur le réseau pour ce site
echo   AU0023 . . . . . : la passerelle tient la clé, aucune clé demandée
echo   AU0024 . . . . . : fichiers secteur listés
echo   AU0101 . . . . . : entrée vide
echo   AU0102 . . . . . : aucun hachage
echo   AU0103 . . . . . : signe hors de l'alphabet
echo   AU0104 . . . . . : forme de la clé R
echo   AU0105 . . . . . : forme de la série
echo   AU0106 . . . . . : table des places absente ou ligne courte
echo   AU0107 . . . . . : nom de site
echo   AU0108 . . . . . : fichier clé incomplet
echo   AU0109 . . . . . : aucun fichier hostname dans le dossier du site
goto back

rem ---------------------------------------------------------------- Exitar
:p_quit
call :size 23
set "ms=box"
set "mh="
set "mt=                                              Aureus  -  Exitar"
set "mq=Retour "
set "mn=2"
set "m1= Exitar         sortir d'Aureus                               "
set "m2= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto quit
goto main

:p_adv
call :size 23
set "bk=p_adv"
set "ms=box"
set "mh="
set "mt=                                              Aureus  -  Avancé"
set "mq=Retour "
set "mn=3"
set "m1= Encoder        faire la clé R et la série d'un texte         "
set "m2= Décoder        relire une série avec sa clé R                "
set "m3= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_encode
if !sel!==2 goto do_decode
goto main

:p_sec
call :size 23
set "bk=p_sec"
set "ms=box"
set "mh="
set "mt=                                             Aureus  -  Sécurité"
set "mq=Retour "
set "mn=4"
set "m1= Faire la clé   écrire le fichier clé d'un site               "
set "m2= Porte          vérifier une clé présentée                    "
set "m3= Fichiers clé   lister les fichiers clé du dossier            "
set "m4= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_key
if !sel!==2 goto do_gate
if !sel!==3 goto do_list
goto main

rem ---------------------------------------------------------------- Avancé : encoder
:do_encode
call :work
call :askR
if defined err goto !err!
set "text="
set /p "text=Entrez le texte à encoder (Entrée = le site) : "
if not defined text set "text=!site!"
set text=!text:"=!
if not defined text goto e_empty
call :places
if defined err goto e_kgt
call :encode
if defined err goto e_char
echo.
echo RÉSULTAT
echo %RULE%
echo.
echo Clé R : !num!/!den!
echo.
echo Série :
echo !serie!
call :show
echo.
echo Conservez la clé R avec la série pour pouvoir décoder.
echo R est la ligne rationnelle du site. Qui tient R passe sa porte.
goto back

rem ---------------------------------------------------------------- Avancé : décoder
:do_decode
call :work
set "serie="
set /p "serie=Entrez la série : "
if not defined serie goto e_empty
set "key="
set /p "key=Entrez la clé R : "
if not defined key goto e_empty
call :splitkey
if defined err goto e_key
echo.
call :places
if defined err goto e_kgt
call :unserie
if defined bad goto e_rep
echo.
echo TEXTE DÉCODÉ
echo %RULE%
echo(!out!
call :show
goto back

rem ---------------------------------------------------------------- Sécurité : faire la clé d'un site
rem  the key file holds the serie of the site's own name; this is what the gate reads.
:do_key
call :work
call :askR
if defined err goto !err!
call :sitename
if not defined ok goto e_site
set "text=!site!"
call :places
if defined err goto e_kgt
call :encode
if defined err goto e_char
set "KF=key_!site!"
>"!KF!" echo site : !site!
>>"!KF!" echo R : !num!/!den!
>>"!KF!" echo serie : !serie!
>>"!KF!" echo fait : %date%
echo AU0004: fichier clé écrit : !KF!
rem  the hostname file, in the site's own directory: the serie and no R.
if not exist "!site!\" md "!site!" >nul 2>&1
>"!site!\hostname" echo serie : !serie!
if exist "!site!\hostname" echo AU0006: fichier hostname écrit : !site!\hostname
echo.
echo Clé R : !num!/!den!
echo.
echo Série : !serie!
goto back

rem ---------------------------------------------------------------- Sécurité : la porte
rem  the gateway reads the site's key file and checks the key the visitor presents.
:do_gate
call :work
set "site="
set /p "site=Entrez le site : "
if not defined site goto e_empty
call :sitename
if not defined ok goto e_site
set "KF=key_!site!"
if not exist "!KF!" (
  echo.
  echo AU0012: aucun fichier clé à la passerelle pour ce site : le visiteur doit apporter la clé
  goto back
)
set "fR="
set "serie="
for /f "usebackq tokens=1,* delims=:" %%A in ("!KF!") do (
  if "%%A"=="R " set "fR=%%B"
  if "%%A"=="serie " set "serie=%%B"
)
if not defined fR goto e_file
if not defined serie goto e_file
set "fR=!fR: =!"
set "serie=!serie: =!"
set "key="
set /p "key=Entrez la clé R présentée : "
if not defined key goto e_empty
call :splitkey
if defined err goto e_key
if not "!num!/!den!"=="!fR!" goto refused
echo.
call :places
if defined err goto e_kgt
call :unserie
if defined bad goto refused
if not "!out!"=="!site!" goto refused
echo.
echo !ESC![92mAU0010: VÉRIFIÉ - la porte s'ouvre, la connexion peut se faire!ESC![0m
goto back
:refused
echo.
echo !ESC![91mAU0011: REFUSÉ - le site n'est pas interrogé!ESC![0m
goto back

rem ---------------------------------------------------------------- Sécurité : les fichiers clé
:do_list
call :work
set "kn=0"
for /f "delims=" %%F in ('dir /b key_* 2^>nul') do (
  echo   %%F
  set /a "kn+=1"
)
echo.
echo AU0005: !kn! fichiers clé dans ce dossier
goto back

rem ---------------------------------------------------------------- BugmazeNet
:p_bug
call :size 23
set "bk=p_bug"
set "ms=box"
set "mh="
set "mt=                                            Aureus  -  BugmazeNet"
set "mq=Retour "
set "mn=3"
set "m1= Secteur        entrer dans le secteur d'un site              "
set "m2= Carte          lister les fichiers secteur du dossier        "
set "m3= Retour         revenir au menu                               "
call :pick
if !sel!==1 goto do_sector
if !sel!==2 goto do_map
goto main

rem ---------------------------------------------------------------- BugmazeNet : le secteur d'un site, le renvoi
rem  the seat is read from the sector files; R only confirms the forwarding.
:do_sector
call :work
set "site="
set /p "site=Entrez le site : "
if not defined site goto e_empty
call :sitename
if not defined ok goto e_site
set "sec="
set "sn="
set "seat="
for %%F in (DXo*.clos) do (
  for /f "usebackq tokens=1-3" %%A in ("%%F") do (
    if /i "%%C"=="!site!" (
      set "sec=%%~nF"
      set "sn=%%A"
      set "seat=%%B"
    )
  )
)
if not defined sec (
  echo.
  echo AU0022: aucun siège sur le réseau pour ce site : il n'est dans aucun fichier secteur
  goto back
)
echo.
echo AU0020: fichier secteur lu : !sec!.clos
set "KF=key_!site!"
if exist "!KF!" (
  echo AU0023: la passerelle tient la clé de ce site : aucune clé n'est demandée
  goto bug_open
)
set "HN=!site!\hostname"
if not exist "!HN!" goto e_host
set "serie="
for /f "usebackq tokens=1,* delims=:" %%A in ("!HN!") do (
  if "%%A"=="serie " set "serie=%%B"
)
if not defined serie goto e_file
set "serie=!serie: =!"
set "key="
set /p "key=Entrez la clé R présentée : "
if not defined key goto e_empty
call :splitkey
if defined err goto e_key
echo.
call :places
if defined err goto e_kgt
call :unserie
if defined bad goto refused
if not "!out!"=="!site!" goto refused
:bug_open
echo.
for /l %%n in (1,1,3) do (
  echo Déchiffrement du fichier .clos
  echo Déchiffrement du fichier .clos.
  echo Déchiffrement du fichier .clos..
  echo Déchiffrement du fichier .clos...
  ping -n 2 127.1 >nul 2>nul
)
echo.
echo Bienvenue au secteur !sec!-!sn! de .clos
echo.
echo !ESC![92mAU0021: RENVOYÉ - 172.16.0.1 → !seat!!ESC![0m
goto back

rem ---------------------------------------------------------------- BugmazeNet : la carte
:do_map
call :work
set "kn=0"
for %%F in (DXo*.clos) do (
  set /a "kn+=1"
  for /f "usebackq tokens=1-2" %%A in ("%%F") do echo   %%~nF-%%A . . . . . : %%B
)
echo.
echo AU0024: !kn! fichiers secteur dans ce dossier
goto back

rem ---------------------------------------------------------------- errors
:e_empty
call :red "AU0101: entrée vide"
goto fail
:e_hash
call :red "AU0102: certutil n'a donné aucun hachage"
goto fail
:e_char
call :red "AU0103: un signe est hors de l'alphabet. Lettres, chiffres, espace . , - _ : / @"
goto fail
:e_key
call :red "AU0104: la clé R doit être numérateur/dénominateur, chiffres seulement"
goto fail
:e_rep
call :red "AU0105: la série doit être des places YYXX jointes par des deux-points"
goto fail
:e_kgt
call :red "AU0106: %KGT% manque à côté d'Aureus, ou une de ses lignes tient moins de 500 nombres"
goto fail
:e_site
call :red "AU0107: un nom de site est lettres, chiffres . - _ et 64 signes au plus"
goto fail
:e_file
call :red "AU0108: le fichier clé ne tient ni R ni série"
goto fail
:e_host
call :red "AU0109: aucun fichier hostname dans le dossier du site"
goto fail

:back
pause
goto !bk!
:fail
echo ......Program exits!
ping -n 3 127.1 >nul 2>nul
:quit
if defined OCP chcp %OCP% >nul
exit /b

rem ---------------------------------------------------------------- pick  mt mq mn m1.. -> sel (0 = Q)
:pick
set "sel=1"
:pick_loop
cls
<nul set /p "=!ESC![?25l"
if defined mh (
  call :header
) else (
  echo.
  echo.
  echo.
)
echo.
echo(!mt!
echo.
if "!ms!"=="eq" (
  for /l %%i in (1,1,3) do (
    if !sel!==%%i (
      echo(!pre%%i!!ESC![7m!m%%i!!ESC![0m
    ) else (
      echo(!pre%%i!!m%%i!
    )
  )
  echo.
) else (
  echo(!PAD!╔!BAR!╗
  for /l %%i in (1,1,!mn!) do (
    if !sel!==%%i (
      echo(!PAD!║!ESC![7m!m%%i!!ESC![0m║
    ) else (
      echo(!PAD!║!m%%i!║
    )
  )
  echo(!PAD!╚!BAR!╝
  set /a "fill=4-mn"
  for /l %%i in (1,1,!fill!) do echo.
  echo.
)
echo(!TAG!
rem  one key: 1 up, 2 down, 3 choose, 4 back. PowerShell reads the arrows; without it, W S X Q by choice.
powershell -NoProfile -Command "$k=[string][Console]::ReadKey($true).Key; if($k -in 'UpArrow','W'){exit 1}; if($k -in 'DownArrow','S'){exit 2}; if($k -in 'Enter','X'){exit 3}; if($k -in 'Escape','Q'){exit 4}; exit 0" 2>nul
set "k=!errorlevel!"
if !k! gtr 4 (
  choice /c WSXQ /n >nul
  set "k=!errorlevel!"
)
if !k!==1 set /a "sel=(sel+mn-2)%%mn+1"
if !k!==2 set /a "sel=sel%%mn+1"
if !k!==4 set "sel=0"
if !k! lss 3 goto pick_loop
<nul set /p "=!ESC![?25h"
exit /b

rem ---------------------------------------------------------------- work  a tall page for the work
:work
call :size 46
cls
echo.
echo(!mt!
echo.
exit /b

rem ---------------------------------------------------------------- size  lines -> the window fits the page
rem  "mode con" sizes the old console; Windows Terminal ignores it and obeys the escape instead.
:size
mode con cols=%COLS% lines=%~1 >nul 2>&1
chcp 65001 >nul
<nul set /p "=!ESC![8;%~1;%COLS%t"
exit /b

rem ---------------------------------------------------------------- askR  site, PGP number -> num den
:askR
set "err="
set "site="
set /p "site=Entrez le site : "
if not defined site (
  set "err=e_empty"
  exit /b
)
set "pgp="
set /p "pgp=Entrez le nombre PGP : "
if not defined pgp (
  set "err=e_empty"
  exit /b
)
set "HF=%TEMP%\aureus_%RANDOM%%RANDOM%.tmp"
>"!HF!" echo(!site!/!pgp!
set "h="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "!HF!" SHA256') do if not defined h set "h=%%H"
del "!HF!" >nul 2>&1
if defined h set "h=!h: =!"
if not defined h (
  set "err=e_hash"
  exit /b
)
if "!h:~63,1!"=="" (
  set "err=e_hash"
  exit /b
)
call :hex2dec "!h:~0,32!" num
call :hex2dec "!h:~32,32!" den
echo.
echo AU0003: la clé R est faite du site et du nombre PGP
exit /b

:red
echo.
echo !ESC![91m%~1!ESC![0m
exit /b

rem ---------------------------------------------------------------- header
:header
echo                                                      IPv4                  IPv6             IPv9
echo  Number of Addresses  . . . . . . . . . . . . . . . .4294967296 . . . . . .3.40282E+38  . . 1.15792E+77
echo  Addresses per square kilometer on Earth  . . . . . .8.41985355 . . . . . .6.6709E+29 . . . 2.26999E+68
echo  Addresses per square meter on Earth  . . . . . . . .0.00000841985355 . . .6.6709E+23 . . . 2.26999E+62
echo  Addresses per square millimeter on Earth . . . . . .0  . . . . . . . . . .6.6709E+17 . . . 2.26999E+56
echo  Addresses per atoms on Earth . . . . . . . . . . . .0  . . . . . . . . . .0  . . . . . . . 1.15792E+27
echo  Addresses per atoms in our Solar System  . . . . . .0  . . . . . . . . . .0  . . . . . . . 9.64934E+20
echo  Addresses per atoms in our Galaxy  . . . . . . . . .0  . . . . . . . . . .0  . . . . . . . 0.4824670385
echo  Addresses per atoms in the Universe  . . . . . . . .0  . . . . . . . . . .0  . . . . . . . 0.001157920892
exit /b

rem ---------------------------------------------------------------- sitename  -> ok
:sitename
set "ok=1"
if not "!site:~64,1!"=="" set "ok="
for /l %%n in (0,1,63) do (
  set "ch=!site:~%%n,1!"
  if defined ch (
    set "fl="
    for /l %%m in (1,1,62) do if "!AB:~%%m,1!"=="!ch!" set "fl=1"
    if "!ch!"=="." set "fl=1"
    if "!ch!"=="-" set "fl=1"
    if "!ch!"=="_" set "fl=1"
    if not defined fl set "ok="
  )
)
exit /b

rem ---------------------------------------------------------------- splitkey  key -> num den
:splitkey
set "err="
set "key=!key: =!"
set "num="
set "den="
for /f "tokens=1,2 delims=/" %%A in ("!key!") do (
  set "num=%%A"
  set "den=%%B"
)
if not defined num set "err=1"
if not defined den set "err=1"
if defined err exit /b
for /f "delims=0123456789" %%Z in ("!num!!den!") do set "err=1"
exit /b

rem ---------------------------------------------------------------- hex2dec  "32 hex digits"  name
rem  a number of 128 bits written out in decimal, made odd. Ten cells of four digits.
:hex2dec
set "hin=%~1"
for /l %%k in (0,1,9) do set "L%%k=0"
for /l %%n in (0,1,31) do (
  set /a "cy=0x!hin:~%%n,1!"
  for /l %%k in (0,1,9) do set /a "v=L%%k*16+cy, L%%k=v%%10000, cy=v/10000"
)
set /a "L0|=1"
set "o="
for /l %%k in (9,-1,0) do (
  if defined o (
    set "zp=0000!L%%k!"
    set "o=!o!!zp:~-4!"
  ) else (
    if not "!L%%k!"=="0" set "o=!L%%k!"
  )
)
set "%~2=!o!"
exit /b

rem ---------------------------------------------------------------- places  from num, den and KGT.clos
rem  the digits of R, four at a time, are fed to the ring. Where the ring stops picks a line of
rem  KGT.clos. The 500 numbers of that line, taken in pairs (n, n+245), move the 256 places.
:places
set "err="
if not exist "%KGT%" (
  set "err=1"
  exit /b
)
set "DG=!num!!den!00000000000000000000000000000000000000000000000000000000000000000000000000000000"
set "s=1"
for /l %%n in (0,1,19) do (
  set /a "q=%%n*4"
  for %%q in (!q!) do set /a "c=1!DG:~%%q,4!-10000"
  set /a "!XC!"
  if !s!==0 set "s=1"
  set /a "!T8!"
)
set "nl=0"
for /f %%C in ('type "%KGT%" ^| find /c /v ""') do set "nl=%%C"
if !nl! lss 1 (
  set "err=1"
  exit /b
)
echo AU0001: %KGT% lu, !nl! lignes
set /a "ln=s %% nl"
set "row="
call :readline !ln!
set "c=0"
for %%k in (!row!) do (
  set "k_!c!=%%k"
  set /a "c+=1"
)
if !c! lss 500 (
  set "err=1"
  exit /b
)
echo AU0002: la ligne !ln! sur !nl! déplace les places
for /l %%i in (0,1,255) do set "p_%%i=%%i"
for /l %%n in (0,1,254) do (
  set /a "i=255-%%n, m=%%n+245"
  for %%m in (!m!) do set /a "j=((k_%%n-10)*89+(k_%%m-10)) %% (i+1)"
  for %%a in (!i!) do for %%b in (!j!) do (
    set "sw=!p_%%a!"
    set "p_%%a=!p_%%b!"
    set "p_%%b=!sw!"
  )
)
for /l %%i in (0,1,255) do set "q_!p_%%i!=%%i"
exit /b

:readline
if "%~1"=="0" (
  for /f "usebackq delims=" %%L in ("%KGT%") do (
    set "row=%%L"
    goto rl_done
  )
) else (
  for /f "usebackq skip=%~1 delims=" %%L in ("%KGT%") do (
    set "row=%%L"
    goto rl_done
  )
)
:rl_done
exit /b

rem ---------------------------------------------------------------- encode  text -> serie
rem  a sign -> its number in the alphabet -> its place, moved on by the ring -> row, column.
:encode
set "err="
set "serie="
set "rest=!text!"
:enc_loop
if not defined rest goto enc_done
set "ch=!rest:~0,1!"
set "rest=!rest:~1!"
set "code="
for /l %%n in (0,1,69) do if "!AB:~%%n,1!"=="!ch!" set "code=%%n"
if not defined code (
  set "err=1"
  exit /b
)
set /a "!T8!"
for %%c in (!code!) do set /a "cell=(p_%%c+(s&255))&255, y=cell>>4, x=cell&15"
for %%a in (!y!) do for %%b in (!x!) do set "serie=!serie!:0!HEX:~%%a,1!0!HEX:~%%b,1!"
goto enc_loop
:enc_done
set "serie=!serie:~1!"
exit /b

rem ---------------------------------------------------------------- unserie  serie -> out
:unserie
set "out="
set "bad="
for /f "delims=0123456789ABCDEFabcdef: " %%Z in ("!serie!") do set "bad=1"
if defined bad exit /b
set "sr=!serie::= !"
for %%T in (!sr!) do (
  set "tk=%%T"
  if "!tk:~3,1!"=="" set "bad=1"
  if not "!tk:~4,1!"=="" set "bad=1"
  if not defined bad (
    set /a "!T8!"
    set /a "cell=((0x!tk:~0,2!*16+0x!tk:~2,2!)-(s&255))&255"
    for %%c in (!cell!) do set "code=!q_%%c!"
    if !code! lss 70 (
      for %%c in (!code!) do set "out=!out!!AB:~%%c,1!"
    ) else (
      set "out=!out!?"
    )
  )
)
exit /b

rem ---------------------------------------------------------------- show the matrix
:show
echo.
echo MATRICE 16x16:
echo ----------------------------------------------------------------------
for /l %%y in (0,1,15) do (
  set "line="
  for /l %%x in (0,1,15) do (
    set /a "v=%%y*16+%%x"
    for %%v in (!v!) do set /a "v=p_%%v"
    set /a "a=v>>4, b=v&15"
    for %%a in (!a!) do for %%b in (!b!) do set "line=!line! !HEX:~%%a,1!!HEX:~%%b,1!"
  )
  echo !line:~1!
)
echo ----------------------------------------------------------------------
exit /b
