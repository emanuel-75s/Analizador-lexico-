package com.compiladores.analizador_lexico;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.nio.charset.StandardCharsets;
import java.util.Map;

@Controller
public class AnalizadorController {

	@Autowired
    private AnalizadorService service;

    // Página principal
    @GetMapping("/")
    public String index() {
        return "index";  // busca templates/index.html
    }

    // Analizar texto pegado directamente
    @PostMapping("/analizar")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> analizar(
            @RequestParam("codigo") String codigo) {
        return ResponseEntity.ok(service.analizar(codigo));
    }

    // Analizar archivo .txt subido
    @PostMapping("/analizarArchivo")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> analizarArchivo(
            @RequestParam("archivo") MultipartFile archivo) {
        try {
            String contenido = new String(archivo.getBytes(), StandardCharsets.UTF_8);
            return ResponseEntity.ok(service.analizar(contenido));
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
	
}
