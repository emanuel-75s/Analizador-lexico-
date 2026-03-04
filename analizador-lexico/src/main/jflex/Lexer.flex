package com.compiladores.analizador_lexico;

%%

%class Lexer
%unicode
%type Token
%line
%column

%{
    private java.util.List<Token> tokens = new java.util.ArrayList<>();
    private java.util.List<String> errores = new java.util.ArrayList<>();
    private java.util.Map<String, Token> tablaSimbolos = new java.util.LinkedHashMap<>();

    public java.util.List<Token> getTokens() { return tokens; }
    public java.util.List<String> getErrores() { return errores; }
    public java.util.Map<String, Token> getTablaSimbolos() { return tablaSimbolos; }

    private void agregarToken(String tipo, String lexema) {
        Token t = new Token(tipo, lexema, yyline + 1, yycolumn + 1);
        tokens.add(t);
        if (tipo.equals("IDENTIFICADOR")) {
            tablaSimbolos.put(lexema, t);
        }
    }
%}

/* ── Definiciones auxiliares ── */
Letra        = [a-zA-Z_$]
Digito       = [0-9]
AlphaNum     = ({Letra}|{Digito})
Espacios     = [ \t\r\n]+

EnteroLit    = {Digito}+
DoubleLit    = {Digito}+"."{Digito}+([eE][+-]?{Digito}+)?
FloatLit     = {Digito}+"."{Digito}+([eE][+-]?{Digito}+)?[fF]
CientLit     = {Digito}+[eE][+-]?{Digito}+
LongLit      = {Digito}+[lL]
CharLit      = \'([^\'\\]|\\.)\'
StringLit    = \"([^\"\\]|\\.)*\"
BoolLit      = "true"|"false"
NullLit      = "null"
Identificador = {Letra}{AlphaNum}*

ComentLinea  = "//"[^\r\n]*
ComentBloque = "/*"[^*]*"*"+([^/*][^*]*"*"+)*"/"

%%

/* ── Comentarios (ignorar) ── */
{ComentLinea}   { /* ignorar */ }
{ComentBloque}  { /* ignorar */ }

/* ── Espacios (ignorar) ── */
{Espacios}      { /* ignorar */ }

/* ── Palabras reservadas ── */
"abstract"      { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"assert"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"boolean"       { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"break"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"byte"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"case"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"catch"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"char"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"class"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"const"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"continue"      { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"default"       { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"do"            { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"double"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"else"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"enum"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"extends"       { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"final"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"finally"       { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"float"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"for"           { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"goto"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"if"            { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"implements"    { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"import"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"instanceof"    { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"int"           { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"interface"     { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"long"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"native"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"new"           { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"package"       { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"private"       { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"protected"     { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"public"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"return"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"short"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"static"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"strictfp"      { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"super"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"switch"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"synchronized"  { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"this"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"throw"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"throws"        { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"transient"     { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"try"           { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"void"          { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"volatile"      { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }
"while"         { agregarToken("RESERVADA", yytext()); return new Token("RESERVADA", yytext(), yyline+1, yycolumn+1); }

/* ── Literales ── */
{BoolLit}       { agregarToken("LITERAL_BOOL", yytext()); return new Token("LITERAL_BOOL", yytext(), yyline+1, yycolumn+1); }
{NullLit}       { agregarToken("LITERAL_NULL", yytext()); return new Token("LITERAL_NULL", yytext(), yyline+1, yycolumn+1); }
{CientLit}      { agregarToken("LITERAL_CIENTIFICO", yytext()); return new Token("LITERAL_CIENTIFICO", yytext(), yyline+1, yycolumn+1); }
{FloatLit}      { agregarToken("LITERAL_FLOAT", yytext()); return new Token("LITERAL_FLOAT", yytext(), yyline+1, yycolumn+1); }
{DoubleLit}     { agregarToken("LITERAL_DOUBLE", yytext()); return new Token("LITERAL_DOUBLE", yytext(), yyline+1, yycolumn+1); }
{LongLit}       { agregarToken("LITERAL_LONG", yytext()); return new Token("LITERAL_LONG", yytext(), yyline+1, yycolumn+1); }
{EnteroLit}     { agregarToken("LITERAL_ENTERO", yytext()); return new Token("LITERAL_ENTERO", yytext(), yyline+1, yycolumn+1); }
{CharLit}       { agregarToken("LITERAL_CHAR", yytext()); return new Token("LITERAL_CHAR", yytext(), yyline+1, yycolumn+1); }
{StringLit}     { agregarToken("LITERAL_STRING", yytext()); return new Token("LITERAL_STRING", yytext(), yyline+1, yycolumn+1); }

/* ── Identificadores (DESPUÉS de reservadas) ── */
{Identificador} { agregarToken("IDENTIFICADOR", yytext()); return new Token("IDENTIFICADOR", yytext(), yyline+1, yycolumn+1); }

/* ── Operadores ── */
">>>="  { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
">>="   { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"<<="   { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
">>>"   { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"=="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"!="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"<="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
">="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"&&"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"||"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"++"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"--"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"+="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"-="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"*="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"/="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"%="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"&="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"|="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"^="    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
">>"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"<<"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"->"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"::"    { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"+"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"-"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"*"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"/"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"%"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"="     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"<"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
">"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"!"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"~"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"&"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"|"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"^"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
"?"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }
":"     { agregarToken("OPERADOR", yytext()); return new Token("OPERADOR", yytext(), yyline+1, yycolumn+1); }

/* ── Delimitadores / Puntuación ── */
"("     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
")"     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"{"     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"}"     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"["     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"]"     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
";"     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
","     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"."     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"@"     { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }
"..."   { agregarToken("PUNTUACION", yytext()); return new Token("PUNTUACION", yytext(), yyline+1, yycolumn+1); }

/* ── Errores léxicos ── */
[^]     {
    String msg = "Error léxico: carácter no reconocido '" + yytext() +
                 "' en línea " + (yyline+1) + ", columna " + (yycolumn+1);
    errores.add(msg);
    return new Token("ERROR", yytext(), yyline+1, yycolumn+1);
}