import 'package:flutter/material.dart';

class AnalysisView extends StatelessWidget {
  final Color unexBlue = const Color(0xFF141338);
  final Color unexGreen = const Color(0xFF8EE206);

  const AnalysisView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Column(
        children: [
          // CABEÇALHO COM BOTÃO DE VOLTAR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
            color: Colors.white,
            child: Row(
              children: [
                // O BOTÃO DE VOLTAR NO CANTO
                InkWell(
                  onTap: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(50),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.arrow_back_ios_new,
                        color: unexBlue, size: 20),
                  ),
                ),
                const SizedBox(width: 20),
                Text("Análise Detalhada",
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: unexBlue)),
              ],
            ),
          ),

          // CONTEÚDO DOS GRÁFICOS/BARRAS
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Container(
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 10)
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Uso do Orçamento Mensal",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 40),
                        _buildProgress(
                            title: "Educação (Unex)",
                            value: 0.8,
                            color: unexBlue),
                        const SizedBox(height: 30),
                        _buildProgress(
                            title: "Alimentação",
                            value: 0.45,
                            color: unexGreen),
                        const SizedBox(height: 30),
                        _buildProgress(
                            title: "Transporte",
                            value: 0.20,
                            color: Colors.blueAccent),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // Função para criar barras de progresso bonitas
  Widget _buildProgress(
      {required String title, required double value, required Color color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text("${(value * 100).toInt()}%",
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: color, fontSize: 16)),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: value,
            color: color,
            backgroundColor: color.withOpacity(0.1),
            minHeight: 12,
          ),
        ),
      ],
    );
  }
}
