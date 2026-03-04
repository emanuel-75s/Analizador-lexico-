package com.compiladores.analizador_lexico;
import org.springframework.stereotype.Service;
import java.io.StringReader;
import java.util.*;

@Service
public class AnalizadorService {

	public Map<String, Object> analizar(String codigoFuente) {
        Map<String, Object> resultado = new LinkedHashMap<>();
        try {
            Lexer lexer = new Lexer(new StringReader(codigoFuente));
            Token t;
            // Consumir todos los tokens
            while ((t = lexer.yylex()) != null) { }

            resultado.put("tokens",       lexer.getTokens());
            resultado.put("tablaSimbolos", lexer.getTablaSimbolos().values());
            resultado.put("errores",      lexer.getErrores());
            resultado.put("totalTokens",  lexer.getTokens().size());
            resultado.put("totalErrores", lexer.getErrores().size());

        } catch (Exception e) {
            resultado.put("error", "Error interno: " + e.getMessage());
        }
        return resultado;
    }
}
