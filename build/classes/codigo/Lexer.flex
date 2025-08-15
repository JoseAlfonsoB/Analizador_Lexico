package codigo;
import static codigo.Tokens.*; //Clase de enumeracion en donde se incluiran todos nuestros tokens
%%
%class Lexer
%type Tokens
// LENGUAJE: De la A a la Z y el mas es para que analice la palabra hasta encontrar un espacion
L=[a-zA-Z_]+
// DIGITOS: Del 0 al 9
D=[0-9]+
// ESPACIOS: " " espacio en blanco, "\t" tabulador, "\r" retorno de carro, "\n" salto de linea, el mas es en caso de encontrar mas de uno
espacio=[ ,\t,\r,\n]+
%{
    public String lexeme;
%}
%%

// Ignorar espacios en blanco y saltos de línea
{espacio} {/*Ignore*/}
"//".* {/*Ignore*/}

//Aqui pondremos todos nuestros lexemas y esto nos regresara un token
// ---- AHORA SIGUEN TODAS NUESTRA REGLAS REXICAS ----

// COMENTARIOS
"//".* { /* Ignorar */ }
"/*" { /* Ignorar comentario */ }
"*/" { /* Ignorar comentario */ }

// PALABRAS RESERVADAS
"impor" {lexeme=yytext(); return importar;}
"cla" {lexeme=yytext(); return clase;}
"escrib" {lexeme=yytext(); return escribir;}
"imprim" {lexeme=yytext(); return imprimir;}
"lee" {lexeme=yytext(); return leer;}
"si" {lexeme=yytext(); return si;}
"sno" {lexeme=yytext(); return sino;}
"ente" {lexeme=yytext(); return entero;}
"flota" {lexeme=yytext(); return Float;}
"bool" {lexeme=yytext(); return Boolean;}
"str" {lexeme=yytext(); return String;}
"verdadero" {lexeme=yytext(); return opTrue;}
"falso" {lexeme=yytext(); return opFalse;}

// SIMBOLOS
"(" {lexeme=yytext(); return Parentesis_a;}
")" {lexeme=yytext(); return Parentesis_c;}
"{" {lexeme=yytext(); return Llave_a;}
"}" {lexeme=yytext(); return Llave_c;}
";" {lexeme=yytext(); return PuntoComa;}
"\." {lexeme=yytext(); return Punto;}
\" {lexeme=yytext(); return ComillasDob;}
"original" {lexeme=yytext(); return original;}

// OPERADORES ARITMETICOS
"sum" {lexeme=yytext(); return simbSum;}
"rest" {lexeme=yytext(); return simbRes;}
"mult" {lexeme=yytext(); return simbMulti;}
"div" {lexeme=yytext(); return simbDiv;}
"porcen" {lexeme=yytext(); return simbPorcen;}

//OPERADOR DE ASIGNACION
"ig" {lexeme=yytext(); return igualAsig;}

// OPERADORES LOGICOS
"igig" {lexeme=yytext(); return simbIgual;}
"My" {lexeme=yytext(); return simbMayor;}
"Mn" {lexeme=yytext(); return simbMenor;}
"Myig" {lexeme=yytext(); return mayorIgual;}
"Mnig" {lexeme=yytext(); return menorIgual;}
"dif" {lexeme=yytext(); return diferente;}

// COMENTARIOS PERSONLIZADOS
"--(" {return comentApertura;}
")--" {return comentCierre;}

// .:IDENTIFICADORES Y NUMEROS:.

// Esta es una regla sintactica que nos permite analizar los IDENTIFICADORES.
// REGLA: "{L}({L}|{D})" La regla nos dice que un IDENTIFICADOR SIEMPRE debe COMENZAR con una LETRA (L) y despues puede seguir con otra LETRA (L) o un NUMERO (D).
{L}({L}|{D})* {lexeme=yytext(); return Identificador;}

//  Esta es una regla sintactica que nos permite analizar los NUMEROS.
// REGLA: "("(-"{D}+")")|{D}+" La reglas nos dice que un NUMERO puedo INICIAR con un NUMERO (D) y seguir con mas NUMEROS (D).
("(-"{D}+")")|{D}+ {lexeme=yytext(); return Numero;}

// Esta otra regla nos permite reconocer cualquier otro carácter no reconocido.
 . {return ERROR;}

// COMO FUNCIONA ESTA REGLA: En el caso de que nuestro analizador se encuentre con alguna cadena que no se encuentre dentro de los lexemas que nosotros declaramos, esto nos retornara un ERROR

