import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  final Color unexBlue = const Color(0xFF141338);
  final Color unexGreen = const Color(0xFF8EE206);

  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF0F2F5), // Fundo cinza bem claro para dar contraste
      body: Row(
        children: [
          // COLUNA ESQUERDA: Menu Lateral (Sidebar)
          Container(
            width: 250,
            color: unexBlue,
            child: Column(
              children: [
                const SizedBox(height: 40),
                Image.asset('assets/logo_unex.png',
                    height: 60,
                    errorBuilder: (c, e, s) => const SizedBox(height: 60)),
                const SizedBox(height: 40),
                ListTile(
                  leading: const Icon(Icons.dashboard, color: Colors.white),
                  title: const Text('Visão Geral',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                  onTap: () {}, // Já estamos aqui
                ),
                ListTile(
                  leading: Icon(Icons.pie_chart, color: unexGreen),
                  title: Text('Análise de Orçamento',
                      style: TextStyle(color: unexGreen)),
                  onTap: () => Navigator.pushNamed(context, '/analysis'),
                ),
                const Spacer(),
                // Botão de Sair (Logout)
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.white54),
                  title: const Text('Sair da Conta',
                      style: TextStyle(color: Colors.white54)),
                  onTap: () => Navigator.pushReplacementNamed(context, '/'),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),

          // COLUNA DIREITA: Conteúdo Principal
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Seu Painel Financeiro",
                      style:
                          TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),

                  // Card de Saldo Moderno
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: unexBlue,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 10)
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Saldo Disponível",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 16)),
                            const SizedBox(height: 10),
                            Text("R\$ 1.250,00",
                                style: TextStyle(
                                    color: unexGreen,
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: unexGreen,
                            foregroundColor: unexBlue,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 15),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text("Nova Transação",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          onPressed: () {},
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text("Transações Recentes",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),

                  // Lista de Transações em formato de Card Branco
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: const [
                            BoxShadow(color: Colors.black12, blurRadius: 10)
                          ]),
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                                backgroundColor: Colors.green.shade50,
                                child: const Icon(Icons.arrow_upward,
                                    color: Colors.green)),
                            title: const Text("Salário Estágio",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: const Text("10/05/2026"),
                            trailing: const Text("+ R\$ 2.000,00",
                                style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                          ),
                          const Divider(),
                          ListTile(
                            leading: CircleAvatar(
                                backgroundColor: Colors.red.shade50,
                                child: const Icon(Icons.arrow_downward,
                                    color: Colors.red)),
                            title: const Text("Mensalidade Unex",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: const Text("09/05/2026"),
                            trailing: const Text("- R\$ 850,00",
                                style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
