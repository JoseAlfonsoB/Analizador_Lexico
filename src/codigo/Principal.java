/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package codigo;

import java.io.File;

/**
 *
 * @author alfonso
 */
public class Principal {
    public static void main(String[] args) {
        String ruta = "/home/alfonso/NetBeansProjects/AnalizadorLexico/src/codigo/Lexer.flex";
        generarLexer(ruta);
    }
    // YA ESTA LISTO PARA EJECUTARSE, PERO AUN NO LO HAGAS HASTA COLOCAR TODOS TUS LEXEMAS EN LEXER.FLEX
    public static void generarLexer(String ruta){
        File archivo = new File(ruta);
        JFlex.Main.generate(archivo);
    }
}
