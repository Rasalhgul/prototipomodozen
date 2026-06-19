import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  int _analysisStep = 0; // 0: Idle, 1: Analizando, 2: Detectando, 3: Verificando, 4: Resultado
  bool _isAnalyzing = false;
  bool _isReal = true;
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  void _startAnalysis() async {
    setState(() {
      _isAnalyzing = true;
      _analysisStep = 1;
    });

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _analysisStep = 2);

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _analysisStep = 3);

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      _isReal = Random().nextBool(); // Simulamos detección de IA aleatoria
      _analysisStep = 4;
      _isAnalyzing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detector de Autenticidad'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Área de vista previa de imagen
              Container(
                height: 250,
                width: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey[700]!, width: 2),
                  image: _selectedImage != null
                      ? DecorationImage(
                          image: FileImage(File(_selectedImage!.path)),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _selectedImage == null ? const Icon(Icons.image, size: 80, color: Colors.grey) : null,
              ),
              const SizedBox(height: 40),

              if (_analysisStep == 0) ...[
                if (_selectedImage == null)
                  ElevatedButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Seleccionar Foto'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                  )
                else
                  ElevatedButton.icon(
                    onPressed: _startAnalysis,
                    icon: const Icon(Icons.analytics),
                    label: const Text('Analizar Foto'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      textStyle: const TextStyle(fontSize: 18),
                      backgroundColor: Colors.greenAccent,
                      foregroundColor: Colors.black,
                    ),
                  ),
              ],

              if (_isAnalyzing) ...[
                const CircularProgressIndicator(),
                const SizedBox(height: 20),
                Text(
                  _getLoadingText(),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
                  backgroundColor: Colors.grey[800],
                ),
              ],

              if (_analysisStep == 4) ...[
                Icon(_isReal ? Icons.verified_user : Icons.warning_amber_rounded, 
                     color: _isReal ? Colors.green : Colors.redAccent, size: 60),
                const SizedBox(height: 16),
                Text(
                  _isReal ? '¡Imagen Auténtica!' : '¡Alerta de IA Detectada!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _isReal ? Colors.green : Colors.redAccent),
                ),
                const SizedBox(height: 8),
                Text(
                  _isReal 
                      ? 'No se han detectado filtros ni modificaciones. La imagen es 100% natural.' 
                      : 'Nuestro sistema de análisis ha detectado que esta imagen fue generada o severamente alterada utilizando Inteligencia Artificial.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedImage = null;
                      _analysisStep = 0;
                    });
                  },
                  child: const Text('Analizar otra imagen'),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }

  String _getLoadingText() {
    switch (_analysisStep) {
      case 1:
        return 'Analizando imagen...';
      case 2:
        return 'Detectando modificaciones...';
      case 3:
        return 'Verificando autenticidad...';
      default:
        return '';
    }
  }
}