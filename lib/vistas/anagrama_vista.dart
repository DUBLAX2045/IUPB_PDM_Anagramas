import 'package:flutter/material.dart';

class AnagramaVista extends StatefulWidget {
  const AnagramaVista({super.key});

  @override
  State<AnagramaVista> createState() => _AnagramaVistaState();
}

class _AnagramaVistaState extends State<AnagramaVista> {
  final _txtPalabra1 = TextEditingController();
  final _txtPalabra2 = TextEditingController();
  String _mensaje = "";
  bool? _esAnagrama; // null: aún no se ha verificado

  @override
  void dispose() {
    _txtPalabra1.dispose();
    _txtPalabra2.dispose();
    super.dispose();
  }

  // Normaliza: minúsculas, elimina acentos y caracteres no alfanuméricos
  String _normalize(String input) {
    var s = input.toLowerCase();

    const Map<String, String> replaceMap = {
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'ü': 'u',
    };

    replaceMap.forEach((k, v) {
      s = s.replaceAll(k, v);
    });

    return s.replaceAll(RegExp(r'[^a-z0-9ñ]'), '');
  }

  bool _sonAnagramas(String a, String b) {
    final str1 = _normalize(a);
    final str2 = _normalize(b);

    if (str1.length != str2.length) return false;

    final sorted1 = str1.split('')..sort();
    final sorted2 = str2.split('')..sort();

    return sorted1.join() == sorted2.join();
  }

  void _verificarAnagrama() {
    final palabra1 = _txtPalabra1.text.trim();
    final palabra2 = _txtPalabra2.text.trim();

    if (palabra1.isEmpty || palabra2.isEmpty) {
      setState(() {
        _mensaje = "Por favor ingresa ambas palabras o frases.";
        _esAnagrama = null;
      });
      return;
    }

    final resultado = _sonAnagramas(palabra1, palabra2);

    setState(() {
      _esAnagrama = resultado;
      _mensaje = resultado
          ? "✅ Sí, son anagramas."
          : "❌ No, no son anagramas.";
    });

    FocusScope.of(context).unfocus(); // cierra teclado
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verificador de Anagramas"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _txtPalabra1,
              decoration: const InputDecoration(
                labelText: "Primera palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _txtPalabra2,
              decoration: const InputDecoration(
                labelText: "Segunda palabra o frase",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: _verificarAnagrama,
                child: const Text("Verificar"),
              ),
            ),
            const SizedBox(height: 24),
            if (_mensaje.isNotEmpty)
              Column(
                children: [
                  if (_esAnagrama != null)
                    Icon(
                      _esAnagrama! ? Icons.check_circle : Icons.cancel,
                      size: 60,
                      color: _esAnagrama! ? Colors.green : Colors.red,
                    ),
                  const SizedBox(height: 12),
                  Text(
                    _mensaje,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
