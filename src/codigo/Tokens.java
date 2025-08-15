/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Enum.java to edit this template
 */
package codigo;

/**
 *
 * @author alfonso
 */
public enum Tokens {
    //Aqui se incluiran todos los tokens que se nos retornaron en la clase Lexer.flex

    // PALABRAS RESERVADAS
    importar,
    clase,
    escribir,
    imprimir,
    leer,
    si,
    sino,
    entero,
    Float,
    Boolean,
    String,
    opTrue,
    opFalse,
    
    // SIMBOLOS
    Parentesis_a,
    Parentesis_c,
    Llave_a,
    Llave_c,
    PuntoComa,
    Punto,
    ComillasDob,
    original,
    
    // OPERADORES ARITMETICOS
    simbSum,
    simbRes,
    simbMulti,
    simbDiv,
    simbPorcen,
    
    // OPERADOR DE ASIGNACION
    igualAsig,
    
    // OPERADORES LOGICOS
    simbIgual,
    simbMayor,
    simbMenor,
    mayorIgual,
    menorIgual,
    diferente,
    
    // COMENTARIOS PERSONLIZADOS
    comentApertura,
    comentCierre,
    
    // IDENTIFICADORES Y NUMEROS
    Identificador,
    Numero,
    
    // ERROR
    ERROR
}
