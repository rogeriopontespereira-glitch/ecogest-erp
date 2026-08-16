import 'package:flutter/material.dart';

class AbaDashboard extends StatefulWidget {
  const AbaDashboard({super.key});

  @override
  State<AbaDashboard> createState() => _AbaDashboardState();
}

class _AbaDashboardState extends State<AbaDashboard> {
  final int _totalEmpresas = 18;
  final int _empresasAtivas = 16;
  final int _centraisTotal = 18;
  final int _centraisOnline = 17;
  final int _terminaisMobile = 147;
  final int _terminaisAtivos = 139;
  final int _terminaisVencidos = 5;
  final double _receitaMensal = 12850.00;
  final int _vencimentosSeteDias = 7;

  final List<Map<String, dynamic>> _vencimentosProximos = [
    {'empresa': 'Agência Sol Turismo', 'equip': 'MOBILE-008', 'venc': '13/08/2026', 'valor': 39.90},
    {'empresa': 'Turismo Brasil', 'equip': 'MOBILE-004', 'venc': '14/08/2026', 'valor': 39.90},
    {'empresa': 'Passeios RN', 'equip': 'MOBILE-003', 'venc': '15/08/2026', 'valor': 39.90},
    {'empresa': 'Aventura Viagens', 'equip': 'MOBILE-011', 'venc': '16/08/2026', 'valor': 39.90},
    {'empresa': 'Explorar Turismo', 'equip': 'MOBILE-006', 'venc': '17/08/2026', 'valor': 39.90},
  ];

  final List<Map<String, dynamic>> _terminaisAtencao = [
    {'empresa': 'Agência Sol Turismo', 'equip': 'MOBILE-008', 'tipo': 'Mobile', 'user': 'Carlos', 'status': 'Vencido', 'lic': 'Vencida', 'venc': '10/08/2026'},
    {'empresa': 'Turismo Brasil', 'equip': 'MOBILE-004', 'tipo': 'Mobile', 'user': 'Maria', 'status': 'Offline', 'lic': 'Ativa', 'venc': '14/08/2026'},
    {'empresa': 'Passeios RN', 'equip': 'MOBILE-003', 'tipo': 'Mobile', 'user': 'Lucas', 'status': 'Vencido', 'lic': 'Vencida', 'venc': '11/08/2026'},
    {'empresa': 'Aventura Viagens', 'equip': 'CENTRAL-001', 'tipo': 'Central', 'user': '-', 'status': 'Offline', 'lic': 'Ativa', 'venc': '15/08/2026'},
    {'empresa': 'Explorar Turismo', 'equip': 'MOBILE-006', 'tipo': 'Mobile', 'user': 'Ana', 'status': 'Licença expira', 'lic': 'Ativa', 'venc': '17/08/2026'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F11),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Dashboard', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('Visão geral de toda a sua operação', style: TextStyle(color: Colors.white38, fontSize: 10)),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: const Color(0xFF16161A), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)),
                    child: const Row(
                      children: [
                        Text('12/08/2026 - 12/08/2026', style: TextStyle(color: Colors.white70, fontSize: 10)),
                        SizedBox(width: 8),
                        Icon(Icons.calendar_today_outlined, color: Colors.white38, size: 12),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                    onPressed: () {},
                    icon: const Icon(Icons.refresh, size: 14),
                    label: const Text('Atualizar', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 6,
              crossAxisSpacing: 8,
              mainAxisSpacing: 10,
              childAspectRatio: 1.4,
              children: [
                _buildCardTop('Empresas', _totalEmpresas.toString(), '$_empresasAtivas ativas', const Color(0xFF00BFA5), Icons.business_outlined),
                _buildCardTop('Centrais (PC)', _centraisTotal.toString(), '$_centraisOnline online', const Color(0xFF00BFA5), Icons.computer_outlined),
                _buildCardTop('Terminais Mobile', _terminaisMobile.toString(), '$_terminaisAtivos ativos', const Color(0xFF00BFA5), Icons.phone_android_outlined),
                _buildCardTop('Terminais Vencidos', _terminaisVencidos.toString(), '3 hoje', Colors.redAccent, Icons.error_outline),
                _buildCardTop('Receita Mensal', 'R\$ 12.850,00', '+15,7% vs mês anterior', const Color(0xFF00BFA5), Icons.monetization_on_outlined),
                _buildCardTop('Vencimentos (7 dias)', _vencimentosSeteDias.toString(), 'R\$ 1.430,00', Colors.orangeAccent, Icons.calendar_month_outlined),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    height: 220,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Situação dos Terminais', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Row(
                          children: [
                            SizedBox(width: 90, height: 90, child: CustomPaint(painter: _DonutChartPainter(tipo: 'term'))),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _LegendItem('Ativos', '139 (94,6%)', const Color(0xFF00BFA5)),
                                  const SizedBox(height: 4),
                                  _LegendItem('Offline', '3 (2,0%)', Colors.orangeAccent),
                                  const SizedBox(height: 4),
                                  _LegendItem('Vencidos', '5 (3,4%)', Colors.redAccent),
                                  const SizedBox(height: 4),
                                  _LegendItem('Bloqueados', '0 (0%)', Colors.grey),
                                ],
                              ),
                            )
                          ],
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 220,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Status das Centrais (PC)', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        const Spacer(),
                        Row(
                          children: [
                            SizedBox(width: 90, height: 90, child: CustomPaint(painter: _DonutChartPainter(tipo: 'pc'))),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _LegendItem('Online', '17 (94,4%)', const Color(0xFF00BFA5)),
                                  const SizedBox(height: 4),
                                  _LegendItem('Offline', '1 (5,6%)', Colors.orangeAccent),
                                  const SizedBox(height: 4),
                                  _LegendItem('Bloqueadas', '0 (0%)', Colors.redAccent),
                                ],
                              ),
                            )
                          ],
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 220,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Vencimentos próximos (7 dias)', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        const Divider(color: Colors.white10, height: 12),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _vencimentosProximos.length,
                            itemBuilder: (context, idx) {
                              final v = _vencimentosProximos[idx];
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3.0),
                                child: Row(
                                  children: [
                                    Expanded(flex: 2, child: Text(v['empresa'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                                    Expanded(child: Text(v['equip'], style: const TextStyle(color: Colors.white38, fontSize: 9))),
                                    Expanded(child: Text(v['venc'], style: const TextStyle(color: Colors.white38, fontSize: 9))),
                                    Text('R\$ ${v['valor'].toStringAsFixed(2)}', style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const Divider(color: Colors.white10, height: 4),
                        GestureDetector(
                          onTap: () {},
                          child: const Text('Ver todos', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Container(
                    height: 240,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Terminais que precisam de atenção', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        const Divider(color: Colors.white10, height: 12),
                        const Row(
                          children: [
                            Expanded(flex: 2, child: Text('Empresa', style: TextStyle(color: Colors.white38, fontSize: 9))),
                            Expanded(child: Text('Equipamento', style: TextStyle(color: Colors.white38, fontSize: 9))),
                            Expanded(child: Text('Tipo', style: TextStyle(color: Colors.white38, fontSize: 9))),
                            Expanded(child: Text('Usuário', style: TextStyle(color: Colors.white38, fontSize: 9))),
                            Expanded(child: Text('Status', style: TextStyle(color: Colors.white38, fontSize: 9))),
                            Expanded(child: Text('Licença', style: TextStyle(color: Colors.white38, fontSize: 9))),
                            Expanded(child: Text('Vencimento', style: TextStyle(color: Colors.white38, fontSize: 9))),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _terminaisAtencao.length,
                            itemBuilder: (context, idx) {
                              final t = _terminaisAtencao[idx];
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4.0),
                                child: Row(
                                  children: [
                                    Expanded(flex: 2, child: Text(t['empresa'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                                    Expanded(child: Text(t['equip'], style: const TextStyle(color: Colors.white70, fontSize: 9))),
                                    Expanded(child: Text(t['tipo'], style: const TextStyle(color: Colors.white38, fontSize: 9))),
                                    Expanded(child: Text(t['user'], style: const TextStyle(color: Colors.white38, fontSize: 9))),
                                    Expanded(child: _buildBadgeStatus(t['status'])),
                                    Expanded(child: _buildBadgeStatus(t['lic'])),
                                    Expanded(child: Text(t['venc'], style: const TextStyle(color: Colors.white70, fontSize: 9))),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const Divider(color: Colors.white10, height: 4),
                        GestureDetector(
                          onTap: () {},
                          child: const Text('Ver todos os terminais', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: Container(
                    height: 240,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Resumo financeiro', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildMiniFinItem('Receita do mês', 'R\$ 12.850,00', '+15,7% vs mês anterior', const Color(0xFF00BFA5)),
                            _buildMiniFinItem('Recebido', 'R\$ 11.420,00', '88,9% do total', Colors.white),
                            _buildMiniFinItem('Em aberto', 'R\$ 1.430,00', '11,1% do total', Colors.orangeAccent),
                            _buildMiniFinItem('Atrasado', 'R\$ 980,00', '7,6% do total', Colors.redAccent),
                          ],
                        ),
                        const Divider(color: Colors.white10, height: 16),
                        const Text('Receita dos últimos 6 meses', style: TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
                        const Spacer(),
                        SizedBox(height: 70, width: double.infinity, child: CustomPaint(painter: _AreaChartPainter())),
                        const SizedBox(height: 4),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [Text('Mar/26', style: TextStyle(color: Colors.white24, fontSize: 7)), Text('Abr/26', style: TextStyle(color: Colors.white24, fontSize: 7)), Text('Mai/26', style: TextStyle(color: Colors.white24, fontSize: 7)), Text('Jun/26', style: TextStyle(color: Colors.white24, fontSize: 7)), Text('Jul/26', style: TextStyle(color: Colors.white24, fontSize: 7)), Text('Ago/26', style: TextStyle(color: Colors.white24, fontSize: 7))],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Ações rápidas', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildBotaoAcaoRapida('Nova Empresa', Icons.business_center_outlined),
                _buildBotaoAcaoRapida('Novo Terminal', Icons.add_to_home_screen_outlined),
                _buildBotaoAcaoRapida('Gerar Licença', Icons.verified_user_outlined),
                _buildBotaoAcaoRapida('Bloquear Terminal', Icons.block_flipped),
                _buildBotaoAcaoRapida('Relatório Financeiro', Icons.request_quote_outlined),
                _buildBotaoAcaoRapida('Ver Vencimentos', Icons.date_range_outlined),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCardTop(String t, String v, String sub, Color c, IconData i) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: Text(t, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 4), 
              Icon(i, size: 14, color: Colors.white24),
            ],
          ),
          const SizedBox(height: 2),
          Text(v, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 2),
          Text(sub, style: TextStyle(color: sub.contains('ativa') || sub.contains('online') || sub.contains('+15') ? const Color(0xFF00BFA5) : c, fontSize: 9, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildBadgeStatus(String s) {
    final bool isVermelho = s == 'Vencido' || s == 'Vencida';
    final bool isLaranja = s == 'Offline';
    final Color textCol = isVermelho ? Colors.redAccent : (isLaranja ? Colors.orangeAccent : const Color(0xFF00BFA5));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(color: textCol.withOpacity(0.12), borderRadius: BorderRadius.circular(4)),
      child: Text(s, style: TextStyle(color: textCol, fontSize: 8, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
    );
  }

  Widget _buildMiniFinItem(String t, String v, String sub, Color vc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t, style: const TextStyle(color: Colors.white38, fontSize: 9)),
        Text(v, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
        Text(sub, style: TextStyle(color: sub.contains('88,9%') ? const Color(0xFF00BFA5) : vc, fontSize: 8)),
      ],
    );
  }

  Widget _buildBotaoAcaoRapida(String n, IconData i) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        height: 50,
        decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
        child: InkWell(
          onTap: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(i, color: const Color(0xFF00BFA5), size: 16),
              const SizedBox(width: 6),
              Text(n, style: const TextStyle(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String text; final String val; final Color col;
  const _LegendItem(this.text, this.val, this.col);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          UnconstrainedBox(
            child: Container(width: 8, height: 8, decoration: BoxDecoration(color: col, borderRadius: BorderRadius.circular(2))),
          ),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.white38, fontSize: 10)),
          const Spacer(),
          Text(val, style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final String tipo; _DonutChartPainter({required this.tipo});
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2); final radius = size.width / 2;
    final p = Paint()..style = PaintingStyle.stroke..strokeWidth = 14..strokeCap = StrokeCap.round;
    if (tipo == 'term') {
      p.color = Colors.redAccent; canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -1.57, 0.4, false, p);
      p.color = Colors.orangeAccent; canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -1.17, 0.3, false, p);
      p.color = const Color(0xFF00BFA5); canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -0.87, 5.58, false, p);
    } else {
      p.color = Colors.orangeAccent; canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -1.57, 0.5, false, p);
      p.color = const Color(0xFF00BFA5); canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -1.07, 5.78, false, p);
    }
  }
  @override bool shouldRepaint(covariant CustomPainter old) => false;
}

class _AreaChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [const Color(0xFF00BFA5).withOpacity(0.2), const Color(0xFF00BFA5).withOpacity(0.0)]).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    final strokePaint = Paint()..color = const Color(0xFF00BFA5)..style = PaintingStyle.stroke..strokeWidth = 2.0;
    final path = Path()..moveTo(0, size.height * 0.75)..lineTo(size.width * 0.2, size.height * 0.65)..lineTo(size.width * 0.4, size.height * 0.45)..lineTo(size.width * 0.6, size.height * 0.4)..lineTo(size.width * 0.8, size.height * 0.25)..lineTo(size.width, size.height * 0.1);
    final fillPath = Path.from(path)..lineTo(size.width, size.height)..lineTo(0, size.height)..close();
    canvas.drawPath(fillPath, fillPaint); canvas.drawPath(path, strokePaint);
  }
  @override bool shouldRepaint(covariant CustomPainter old) => false;
}
