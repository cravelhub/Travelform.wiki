@ECHO ****************************** PWUPLOAD ********************************
@ECHO *                    START OF PW TABLES UPLOAD JOB                     * 
@ECHO ************************************************************************
@ECHO *
@ECHO OFF

SET ENV-INSTCE=DB2
@REM *************************************************************************
@REM * CHANGE WMAED## TO YOUR SANDBOX ID NUMBER                              *
@REM *************************************************************************
SET ENV-DBNAME=b63_WMA
SET ENV-SCHEMA=VCSTSTNT
SET ENV-USERID=DB2ADMIN
SET ENV-PASSWD=DB2@min5
@REM *************************************************************************
@REM * CHANGE BKP-DATE VALUE TO THE FOLDER NAME FOR PW TO LOAD               *
@REM *************************************************************************
SET BKP-DATE=2018_06_22_PWT

@REM *************************************************************************
@REM * If we're not called from DB2CLP, call ourselves again                 *
@REM *************************************************************************
@if "%DB2CLP%" == "" @db2cmd /c /i /w %0 %* & goto :EOF

SET ENV-BKPDRV=E:\swadhwani\workspaces\BACKUPS\DB\PW
SET ENV-IXFDRV=%ENV-BKPDRV%\%BKP-DATE%
@ECHO %ENV-IXFDRV%
@ECHO *
@ECHO OFF

@ECHO ***************** PWUPLOAD CONNECTION PARAMETER(S) *********************
@ECHO * DATABASE NAME %ENV-DBNAME%
@ECHO * USERID        %ENV-USERID%
@ECHO * PASSWORD      %ENV-PASSWD%
@ECHO * SCHEMA        %ENV-SCHEMA% 
@ECHO ************************************************************************
@ECHO OFF
     
CALL CONNECT %ENV-DBNAME% %ENV-USERID% %ENV-PASSWD% %ENV-SCHEMA%
CALL DB2IMPORT %ENV-DBNAME% %ENV-SCHEMA% %ENV-BKPDRV%\TABLEPWZ.DAT
CALL DB2SETINT %ENV-DBNAME% %ENV-SCHEMA% %ENV-BKPDRV%\TABLEPWZ.DAT

:EXIT
@ECHO ****************************** PWUPLOAD ********************************
@ECHO *                     END OF PW TABLES UPLOAD JOB                      * 
@ECHO ************************************************************************
pause
:EOF