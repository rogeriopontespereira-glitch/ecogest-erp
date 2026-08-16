import 'package:flutter/material.dart';

class AbaPagamentos extends StatefulWidget {
  const AbaPagamentos({super.key});

  @override
  State<AbaPagamentos> createState() => _AbaPagamentosState();
}

class _AbaPagamentosState extends State<AbaPagamentos> {
  // 📡 BANCO DE DADOS MOCKADO RIGOROSAMENTE IDENTICO AO SEU PRINT REAL
  final List<Map<String, dynamic>> _pagamentos = [
    {'id': '#PG-000345', 'empresa': 'Sol Turismo', 'desc': 'Assinatura Mensal', 'plano': 'Pro', 'metodo': 'VISA', 'met_cor': Colors.blue, 'valor': 'R\$ 299,90', 'data': '28/05/2024\n14:32', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)},
    {'id': '#PG-000344', 'empresa': 'Mercado Bom Preço', 'desc': 'Assinatura Mensal', 'plano': 'Plus', 'metodo': 'MASTER', 'met_cor': Colors.orange, 'valor': 'R\$ 199,90', 'data': '28/05/2024\n10:15', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)},
    {'id': '#PG-000343', 'empresa': 'Posto Alvorada', 'desc': 'Assinatura Anual', 'plano': 'Enterprise', 'metodo': 'PIX', 'met_cor': const Color(0xFF00BFA5), 'valor': 'R\$ 2.399,00', 'data': '27/05/2024\n15:45', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)},
    {'id': '#PG-000342', 'empresa': 'Padaria Pão \& Cia', 'desc': 'Assinatura Mensal', 'plano': 'Basic', 'metodo': 'BOLETO', 'met_cor': Colors.grey, 'valor': 'R\$ 99,90', 'data': '27/05/2024\n09:22', 'status': 'Pendente', 'st_cor': Colors.orangeAccent},
    {'id': '#PG-000341', 'empresa': 'Academia Saúde+', 'desc': 'Assinatura Mensal', 'plano': 'Plus', 'metodo': 'VISA', 'met_cor': Colors.blue, 'valor': 'R\$ 199,90', 'data': '26/05/2024\n11:08', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)},
    {'id': '#PG-000340', 'empresa': 'Construtora Vale', 'desc': 'Assinatura Mensal', 'plano': 'Pro', 'metodo': 'PIX', 'met_cor': const Color(0xFF00BFA5), 'valor': 'R\$ 299,90', 'data': '26/05/2024\n08:30', 'status': 'Falhou', 'st_cor': Colors.redAccent},
    {'id': '#PG-000339', 'empresa': 'Restaurante Sabor', 'desc': 'Assinatura Mensal', 'plano': 'Basic', 'metodo': 'MASTER', 'met_cor': Colors.orange, 'valor': 'R\$ 99,90', 'data': '25/05/2024\n13:55', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)},
    {'id': '#PG-000338', 'empresa': 'Loja Estilo', 'desc': 'Assinatura Anual', 'plano': 'Enterprise', 'metodo': 'PIX', 'met_cor': const Color(0xFF00BFA5), 'valor': 'R\$ 2.399,00', 'data': '25/05/2024\n14:20', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)},
    {'id': '#PG-000337', 'empresa': 'Clínica Vida', 'desc': 'Assinatura Mensal', 'plano': 'Plus', 'metodo': 'BOLETO', 'met_cor': Colors.grey, 'valor': 'R\$ 199,90', 'data': '25/05/2024\n09:10', 'status': 'Pendente', 'st_cor': Colors.orangeAccent},
    {'id': '#PG-000336', 'empresa': 'Escritório Lima', 'desc': 'Assinatura Mensal', 'plano': 'Pro', 'metodo': 'VISA', 'met_cor': Colors.blue, 'valor': 'R\$ 299,90', 'data': '24/05/2024\n17:40', 'status': 'Aprovado', 'st_cor': const Color(0xFF00BFA5)}
  ];

  late Map<String, dynamic> _itemSelecionado;

  @override
  void initState() {
    super.initState();
    // 🔒 TRAVA ESCRITA ABSOLUTA: O .first garante o faturamento estável sem travar colchetes no chat
    _itemSelecionado = _pagamentos.first;
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pagamentos', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 2),
                Text('Gerencie e acompanhe todos os pagamentos do sistema.', style: TextStyle(color: Colors.white38, fontSize: 10)),
              ],
            ),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: const Row(children: [Icon(Icons.download, color: Colors.white70, size: 14), SizedBox(width: 4), Text('Exportar', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold))])),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildMiniCardTop('Receita Total', 'R\$ 125.430,50', 'Este mês', '▲ 12,5% vs mês anterior', const Color(0xFF00BFA5), Icons.monetization_on_outlined),
                          const SizedBox(width: 6),
                          _buildMiniCardTop('Pagamentos Aprovados', '342', 'Este mês', '▲ 10,2% vs mês anterior', const Color(0xFF00BFA5), Icons.check_circle_outline),
                          const SizedBox(width: 6),
                          _buildMiniCardTop('Pagamentos Pendentes', '28', 'Este mês', '▼ -4,3% vs mês anterior', Colors.orangeAccent, Icons.access_time),
                          const SizedBox(width: 6),
                          _buildMiniCardTop('Receita Prevista', 'R\$ 48.750,80', 'Próximos 7 dias', 'Previsão de caixa', Colors.blueAccent, Icons.calendar_today_outlined),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          const Text('Histórico de Pagamentos', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 4),
                          const Text('Lista completa de pagamentos realizados e suas situações.', style: TextStyle(color: Colors.white38, fontSize: 8)),
                          const Spacer(),
                          _buildBotaoFiltroTop('Exportar', Icons.upload_file_outlined),
                          const SizedBox(width: 4),
                          _buildBotaoFiltroTop('Filtro avançado', Icons.tune, isTeal: true),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _buildDropdownFalso('Todos os status'),
                          const SizedBox(width: 4),
                          _buildDropdownFalso('Todos os métodos'),
                          const SizedBox(width: 4),
                          _buildDropdownFalso('01/05/2024 - 31/05/2024', icone: Icons.calendar_month_outlined),
                          const Spacer(),
                          Container(
                            width: 130, height: 26,
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)),
                            child: const Row(children: [Text('Buscar pagamento...', style: TextStyle(color: Colors.white24, fontSize: 9)), Spacer(), Icon(Icons.search, color: Colors.white24, size: 11)]),
                          )
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                        child: Table(
                          columnWidths: const {
                            0: FlexColumnWidth(0.9), 1: FlexColumnWidth(2.0), 2: FlexColumnWidth(2.0),
                            3: FlexColumnWidth(1.2), 4: FlexColumnWidth(1.2), 5: FlexColumnWidth(1.2),
                            6: FlexColumnWidth(1.4), 7: FlexColumnWidth(1.5), 8: FlexColumnWidth(0.8),
                          },
                          children: [
                            _buildCabecalhoTabela(),
                            ..._pagamentos.map((p) => _buildLinhaDadoTabela(p)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildPaginacaoRodape(),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // COLUNA DA DIREITA: GRÁFICOS DO PRINT (RECEITA 6 MESES E MÉTODOS)
              Expanded(
                flex: 1,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Receita dos Últimos 6 Meses', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                _buildDropdownFalsoMini('6 meses'),
                              ],
                            ),
                            const SizedBox(height: 14),
                            _buildBarrasGraficoSimulado(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Métodos de Pagamento', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 10),
                            _buildRoscaMetodosSimulado(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Status dos Pagamentos', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildRowStatusFicha('Aprovado', '342', '87%', const Color(0xFF00BFA5)),
                            _buildRowStatusFicha('Pendente', '28', '7%', Colors.orangeAccent),
                            _buildRowStatusFicha('Falhou', '13', '3%', Colors.redAccent),
                            _buildRowStatusFicha('Cancelado', '9', '3%', Colors.white30),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
  // ELEMENTOS ADICIONAIS VETORIAIS DO GRID HISTÓRICO
  TableRow _buildCabecalhoTabela() => const TableRow(decoration: BoxDecoration(color: Color(0xFF1A1A1E)), children: [Padding(padding: EdgeInsets.all(6), child: Text('ID', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Empresa', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Descrição', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Plano', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Método', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Valor', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Status', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Data', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold))), Padding(padding: EdgeInsets.all(6), child: Text('Ações', style: TextStyle(color: Colors.white38, fontSize: 8, fontWeight: FontWeight.bold)))]);
  TableRow _buildLinhaDadoTabela(Map<String, dynamic> p) => TableRow(decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white10))), children: [TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Text(p['id'], style: const TextStyle(color: Colors.white54, fontSize: 8)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Text(p['empresa'], style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Text(p['desc'], style: const TextStyle(color: Colors.white38, fontSize: 8)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Text(p['plano'], style: const TextStyle(color: Colors.white70, fontSize: 8)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Row(children: [Container(width: 4, height: 4, decoration: BoxDecoration(color: p['met_cor'], shape: BoxShape.circle)), const SizedBox(width: 4), Text(p['metodo'], style: const TextStyle(color: Colors.white70, fontSize: 8, fontWeight: FontWeight.bold))]))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Text(p['valor'], style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: p['st_cor'].withOpacity(0.12), borderRadius: BorderRadius.circular(4)), child: Text(p['status'], style: TextStyle(color: p['st_cor'], fontSize: 7, fontWeight: FontWeight.bold), textAlign: TextAlign.center)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: Padding(padding: const EdgeInsets.all(6), child: Text(p['data'], style: const TextStyle(color: Colors.white38, fontSize: 7)))), TableCell(verticalAlignment: TableCellVerticalAlignment.middle, child: const Padding(padding: EdgeInsets.all(6), child: Icon(Icons.more_vert, color: Colors.white38, size: 10)))]);
  Widget _buildMiniCardTop(String t, String v, String sub, String porcentagem, Color corIcone, IconData icone) { bool isNegativo = porcentagem.contains('-'); return Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(t, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)), Icon(icone, size: 13, color: corIcone)]), const SizedBox(height: 4), Text(v, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)), const SizedBox(height: 2), Row(children: [Text(sub + '  ', style: const TextStyle(color: Colors.white24, fontSize: 8)), Text(porcentagem, style: TextStyle(color: t.contains('Prevista') ? Colors.white38 : (isNegativo ? Colors.redAccent : const Color(0xFF00BFA5)), fontSize: 8, fontWeight: FontWeight.bold))])],),),); }
  Widget _buildBotaoFiltroTop(String label, IconData i, {bool isTeal = false}) => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: isTeal ? const Color(0xFF00BFA5) : const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: Row(children: [Icon(i, color: isTeal ? Colors.black : Colors.white70, size: 10), const SizedBox(width: 3), Text(label, style: TextStyle(color: isTeal ? Colors.black : Colors.white70, fontSize: 8, fontWeight: FontWeight.bold))]));
  Widget _buildDropdownFalso(String label, {IconData icone = Icons.keyboard_arrow_down}) => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: Row(children: [Text(label, style: const TextStyle(color: Colors.white70, fontSize: 8)), const SizedBox(width: 4), Icon(icone, color: Colors.white38, size: 10)]));
  Widget _buildDropdownFalsoMini(String label) => Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2), decoration: BoxDecoration(color: const Color(0xFF1C1C1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: Row(children: [Text(label, style: const TextStyle(color: Colors.white38, fontSize: 7)), const SizedBox(width: 2), const Icon(Icons.keyboard_arrow_down, color: Colors.white38, size: 8)]));
  Widget _buildRowStatusFicha(String label, String qtd, String porc, Color c) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(children: [Icon(Icons.check_circle_outline, size: 10, color: c), const SizedBox(width: 4), Text(label, style: const TextStyle(color: Colors.white70, fontSize: 8)), const Spacer(), Text(qtd, style: const TextStyle(color: Colors.white70, fontSize: 8, fontWeight: FontWeight.bold)), const SizedBox(width: 14), Text(porc, style: TextStyle(color: c, fontSize: 8, fontWeight: FontWeight.bold))]));
  Widget _buildBarrasGraficoSimulado() => SizedBox(height: 70, child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.end, children: [_buildBarraUnica('Dec/23', 0.5), _buildBarraUnica('Jan/24', 0.65), _buildBarraUnica('Feb/24', 0.72), _buildBarraUnica('Mar/24', 0.82), _buildBarraUnica('Abr/24', 0.95), _buildBarraUnica('Mai/24', 0.88, isDestake: true)]));
  Widget _buildBarraUnica(String mes, double pct, {bool isDestake = false}) => Column(mainAxisAlignment: MainAxisAlignment.end, children: [Container(width: 14, height: 45 * pct, decoration: BoxDecoration(color: isDestake ? const Color(0xFF00BFA5) : Colors.white12, borderRadius: BorderRadius.circular(2))), const SizedBox(height: 3), Text(mes, style: const TextStyle(color: Colors.white24, fontSize: 6))]);
  Widget _buildRoscaMetodosSimulado() => Row(children: [Container(width: 42, height: 42, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF00BFA5), width: 6))), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLegendaRosca('PIX', '45%', const Color(0xFF00BFA5)), _buildLegendaRosca('Cartão Crédito', '35%', Colors.blueAccent), _buildLegendaRosca('Boleto Bancário', '15%', Colors.orangeAccent), _buildLegendaRosca('Outros', '5%', Colors.white24)]))]);
  Widget _buildLegendaRosca(String l, String p, Color c) => Row(children: [Container(width: 4, height: 4, color: c), const SizedBox(width: 4), Text(l, style: const TextStyle(color: Colors.white38, fontSize: 7)), const Spacer(), Text(p, style: const TextStyle(color: Colors.white70, fontSize: 7, fontWeight: FontWeight.bold))]);
  Widget _buildPaginacaoRodape() => Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Mostrando 1 a 10 de 342 registros', style: TextStyle(color: Colors.white38, fontSize: 8)), const SizedBox(width: 12), Row(children: [const Icon(Icons.chevron_left, color: Colors.white38, size: 12), const SizedBox(width: 4), Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: const Color(0xFF00BFA5), borderRadius: BorderRadius.circular(2)), child: const Text('1', style: TextStyle(color: Colors.black, fontSize: 8, fontWeight: FontWeight.bold))), const SizedBox(width: 4), const Text('2', style: TextStyle(color: Colors.white38, fontSize: 8)), const SizedBox(width: 4), const Text('3', style: TextStyle(color: Colors.white38, fontSize: 8)), const SizedBox(width: 4), const Icon(Icons.chevron_right, color: Colors.white70, size: 12)])]);
}
