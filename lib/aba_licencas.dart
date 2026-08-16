import 'package:flutter/material.dart';

class AbaLicencas extends StatefulWidget {
  const AbaLicencas({super.key});

  @override
  State<AbaLicencas> createState() => _AbaLicencasState();
}

class _AbaLicencasState extends State<AbaLicencas> {
  String _subAbaAtiva = 'Todas';
  bool _switchAcesso = true;
  bool _isPainelDetalhesAberto = true; 
  String _planoSelecionadoFiltro = 'Todos os planos';

  late Map<String, dynamic> _licencaSelecionada;

  final List<Map<String, dynamic>> _listaLicencas = [
    {'id': 'LIC-001', 'emp_sub': 'Agência', 'emp': 'Sol Turismo', 'equip': 'CENTRAL-001', 'tipo': 'Central (PC)', 'isPc': true, 'plano': 'Turismo Pro', 'status': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'valor': 'R\$ 399,00', 'v_raw': 'R\$ 399,00 / mês', 'atv_date': '15/07/2026 10:30', 'user': 'Central', 'disp': 'Dell OptiPlex', 'so': 'Windows 11', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'LIC-002', 'emp_sub': 'Agência', 'emp': 'Sol Turismo', 'equip': 'MOBILE-001', 'tipo': 'Mobile', 'isPc': false, 'plano': 'Turismo Pro', 'status': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'valor': 'R\$ 39,90', 'v_raw': 'R\$ 39,90 / mês', 'atv_date': '15/07/2026 10:30', 'user': 'João Silva', 'disp': 'Motorola G54', 'so': 'Android 14', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'LIC-003', 'emp_sub': 'Agência', 'emp': 'Sol Turismo', 'equip': 'MOBILE-002', 'tipo': 'Mobile', 'isPc': false, 'plano': 'Turismo Pro', 'status': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'valor': 'R\$ 39,90', 'v_raw': 'R\$ 39,90 / mês', 'atv_date': '15/07/2026 10:30', 'user': 'Maria Santos', 'disp': 'Xiaomi Redmi 13', 'so': 'Android 13', 'st_cor': const Color(0xFF00BFA5)},
  ];
  final List<Map<String, dynamic>> _listaLicencasParte2 = [
    {'id': 'LIC-004', 'emp_sub': 'Agência', 'emp': 'Sol Turismo', 'equip': 'MOBILE-003', 'tipo': 'Mobile', 'isPc': false, 'plano': 'Turismo Pro', 'status': 'Vencidas', 'venc': '10/08/2026', 'venc_sub': 'Venceu há 2 dias', 'valor': 'R\$ 39,90', 'v_raw': 'R\$ 39,90 / mês', 'atv_date': '15/07/2026 10:30', 'user': 'Carlos Lima', 'disp': 'Samsung Galaxy A14', 'so': 'Android 13', 'st_cor': Colors.redAccent},
    {'id': 'LIC-005', 'emp_sub': 'Turismo', 'emp': 'Brasil', 'equip': 'MOBILE-004', 'tipo': 'Mobile', 'isPc': false, 'plano': 'Turismo Premium', 'status': 'A Vencer', 'venc': '14/08/2026', 'venc_sub': 'Em 2 dias', 'valor': 'R\$ 39,90', 'v_raw': 'R\$ 39,90 / mês', 'atv_date': '14/07/2026 11:00', 'user': 'Pedro Alves', 'disp': 'Samsung S23', 'so': 'Android 14', 'st_cor': Colors.orangeAccent},
    {'id': 'LIC-006', 'emp_sub': 'Turismo', 'emp': 'Brasil', 'equip': 'CENTRAL-002', 'tipo': 'Central (PC)', 'isPc': true, 'plano': 'Turismo Premium', 'status': 'Ativa', 'venc': '18/08/2026', 'venc_sub': 'Em 6 dias', 'valor': 'R\$ 599,00', 'v_raw': 'R\$ 599,00 / mês', 'atv_date': '18/07/2026 09:15', 'user': 'Central', 'disp': 'HP ProDesk', 'so': 'Windows 10', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'LIC-007', 'emp_sub': 'Passeios', 'emp': 'RN', 'equip': 'MOBILE-005', 'tipo': 'Mobile', 'isPc': false, 'plano': 'Turismo Básico', 'status': 'Vencidas', 'venc': '08/08/2026', 'venc_sub': 'Venceu há 4 dias', 'valor': 'R\$ 29,90', 'v_raw': 'R\$ 29,90 / mês', 'atv_date': '08/07/2026 14:00', 'user': 'Lucas Costa', 'disp': 'Realme C55', 'so': 'Android 13', 'st_cor': Colors.redAccent},
    {'id': 'LIC-008', 'emp_sub': 'Aventura', 'emp': 'Viagens', 'equip': 'MOBILE-006', 'tipo': 'Mobile', 'isPc': false, 'plano': 'Turismo Pro', 'status': 'Suspensas', 'venc': '20/08/2026', 'venc_sub': 'Em 8 dias', 'valor': 'R\$ 39,90', 'v_raw': 'R\$ 39,90 / mês', 'atv_date': '20/07/2026 16:45', 'user': 'Juliana M.', 'disp': 'Motorola Edge 40', 'so': 'Android 14', 'st_cor': Colors.grey},
  ];

  @override
  void initState() {
    super.initState();
    _listaLicencas.addAll(_listaLicencasParte2);
    _licencaSelecionada = _listaLicencas[2];
  }

  @override
  Widget build(BuildContext context) {
    // 🔍 ENGINE DE FILTRAGEM COMBINADA (Dropdown Planos + Sub-abas Superiores)
    final List<Map<String, dynamic>> listaFiltrada = _listaLicencas.where((l) {
      final bool matchPlano = _planoSelecionadoFiltro == 'Todos os planos' || l['plano'] == _planoSelecionadoFiltro;
      bool matchAba = true;
      if (_subAbaAtiva != 'Todas') matchAba = l['status'] == _subAbaAtiva;
      return matchPlano && matchAba;
    }).toList();
    final String cTot = _listaLicencas.length.toString();
    final String cAtv = _listaLicencas.where((l) => l['status'] == 'Ativa').length.toString();
    final String cVenc = _listaLicencas.where((l) => l['status'] == 'Vencidas').length.toString();
    final String cProx = _listaLicencas.where((l) => l['status'] == 'A Vencer').length.toString();
    final String cSusp = _listaLicencas.where((l) => l['status'] == 'Suspensas').length.toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Licenças', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 2),
                Text('Gerencie todas as licenças dos sistemas (Centrais e Terminais Mobile).', style: TextStyle(color: Colors.white38, fontSize: 10)),
              ],
            ),
            Row(children: [_buildFiltroDataTop(), const SizedBox(width: 8), _buildBotaoFiltrosIcone(), const SizedBox(width: 8), _buildBotaoNovaLicencaTeal()])
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildMiniCard('Total de Licenças', cTot, '100% do total', Colors.blueAccent, Icons.key_outlined),
                          const SizedBox(width: 6),
                          _buildMiniCard('Ativas', cAtv, 'Rodando em nuvem', const Color(0xFF00BFA5), Icons.check_circle_outline),
                          const SizedBox(width: 6),
                          _buildMiniCard('A Vencer (7 dias)', cProx, 'Faturamento aberto', Colors.orangeAccent, Icons.access_time),
                          const SizedBox(width: 6),
                          _buildMiniCard('Vencidas', cVenc, 'Bloqueio imediato', Colors.redAccent, Icons.error_outline),
                          const SizedBox(width: 6),
                          _buildMiniCard('Suspensas', cSusp, 'Sinal interrompido', Colors.grey, Icons.pause_circle_outline),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildSubAbaTexto('Todas'),
                          _buildSubAbaTexto('Ativa'),
                          _buildSubAbaTexto('A Vencer'),
                          _buildSubAbaTexto('Vencidas'),
                          _buildSubAbaTexto('Suspensas'),
                          _buildSubAbaTexto('Canceladas'),
                          const Spacer(), 
                          _buildBotaoFiltroPlanoDropdown(), 
                          const SizedBox(width: 6),
                          _buildBotaoExportarTabela(), 
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10, width: 1)),
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              child: Row(
                                children: [
                                  Expanded(flex: 2, child: Text('Licença', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  Expanded(flex: 3, child: Text('Empresa', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  Expanded(flex: 2, child: Text('Equipamento', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  Expanded(flex: 2, child: Text('Tipo', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  Expanded(flex: 2, child: Text('Plano', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  Expanded(flex: 2, child: Text('Status', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                                  Expanded(flex: 2, child: Text('Vencimento', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  Expanded(flex: 2, child: Text('Valor', style: TextStyle(color: Colors.white38, fontSize: 10))),
                                  SizedBox(width: 35, child: Text('Ações', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                                ],
                              ),
                            ),
                            const Divider(color: Colors.white10, height: 1),
                            ListView.separated(
                              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                              itemCount: listaFiltrada.length,
                              separatorBuilder: (context, index) => const Divider(color: Colors.white10, height: 1),
                              itemBuilder: (context, index) {
                                final lic = listaFiltrada[index];
                                final bool isClicado = _licencaSelecionada['id'] == lic['id'] && _isPainelDetalhesAberto;
                                return InkWell(
                                  onTap: () => setState(() {
                                    _licencaSelecionada = lic;
                                    _switchAcesso = lic['status'] == 'Ativa';
                                    _isPainelDetalhesAberto = true;
                                  }),
                                  child: Container(
                                    color: isClicado ? Colors.white.withOpacity(0.04) : Colors.transparent,
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    child: Row(
                                      children: [
                                        Expanded(flex: 2, child: Row(children: [Icon(lic['status'] == 'Ativa' ? Icons.check_circle : Icons.cancel, color: lic['st_cor'], size: 14), const SizedBox(width: 6), Text(lic['id'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))])),
                                        Expanded(flex: 3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(lic['emp_sub'], style: const TextStyle(color: Colors.white38, fontSize: 9)), Text(lic['emp'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)])),
                                        Expanded(flex: 2, child: Text(lic['equip'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
                                        Expanded(flex: 2, child: Text(lic['tipo'], style: TextStyle(color: lic['isPc'] ? Colors.blueAccent : const Color(0xFF00BFA5), fontSize: 11, fontWeight: FontWeight.bold))),
                                        Expanded(flex: 2, child: Text(lic['plano'], style: const TextStyle(color: Colors.white70, fontSize: 10))),
                                        Expanded(flex: 2, child: Center(child: _buildBadgeStatusTabela(lic['status']))),
                                        Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(lic['venc'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), Text(lic['venc_sub'], style: TextStyle(color: lic['status'] == 'Vencidas' ? Colors.redAccent : Colors.orangeAccent, fontSize: 8, fontWeight: FontWeight.bold))])),
                                        Expanded(flex: 2, child: Text(lic['valor'], style: const TextStyle(color: Colors.white70, fontSize: 11))),
                                        // 🔒 MOTOR REATIVO INTEGRADO: Ações rápidas alteram a linha e os cards sem quebra
                                        SizedBox(
                                          width: 35,
                                          child: PopupMenuButton<String>(
                                            icon: const Icon(Icons.more_vert, color: Colors.white24, size: 14),
                                            padding: EdgeInsets.zero,
                                            color: const Color(0xFF141416),
                                            itemBuilder: (context) => [
                                              const PopupMenuItem(value: 'Ativa', child: Text('🟢 Liberar Acesso', style: TextStyle(color: Colors.white, fontSize: 10))),
                                              const PopupMenuItem(value: 'Suspensas', child: Text('🟠 Suspender Sinal', style: TextStyle(color: Colors.white, fontSize: 10))),
                                              const PopupMenuItem(value: 'Vencidas', child: Text('🔴 Revogar Licença', style: TextStyle(color: Colors.white, fontSize: 10))),
                                            ],
                                            onSelected: (val) => setState(() {
                                              lic['status'] = val;
                                              if (val == 'Ativa') { lic['st_cor'] = const Color(0xFF00BFA5); if (_licencaSelecionada['id'] == lic['id']) _switchAcesso = true; }
                                              if (val == 'Suspensas') { lic['st_cor'] = Colors.grey; if (_licencaSelecionada['id'] == lic['id']) _switchAcesso = false; }
                                              if (val == 'Vencidas') { lic['st_cor'] = Colors.redAccent; if (_licencaSelecionada['id'] == lic['id']) _switchAcesso = false; }
                                            }),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildPaginacaoRodape(),
                    ],
                  ),
                ),
              ),
              if (_isPainelDetalhesAberto) ...[
                const SizedBox(width: 10),
                Container(
                  width: 190, margin: const EdgeInsets.only(top: 32), padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_licencaSelecionada['id'], style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900)),
                          IconButton(icon: const Icon(Icons.close, color: Colors.white38, size: 14), padding: EdgeInsets.zero, constraints: const BoxConstraints(), onPressed: () => setState(() => _isPainelDetalhesAberto = false)),
                        ],
                      ),
                      Row(children: [Text(_licencaSelecionada['equip'], style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)), const SizedBox(width: 4), Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: _licencaSelecionada['st_cor'].withOpacity(0.12), borderRadius: BorderRadius.circular(2)), child: Text(_licencaSelecionada['status'] == 'Inadimplente' ? 'Inadimp' : _licencaSelecionada['status'], style: TextStyle(color: _licencaSelecionada['st_cor'], fontSize: 7, fontWeight: FontWeight.bold)))]),
                      const Divider(color: Colors.white10, height: 12),
                      const Text('Informações Gerais', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      _buildLinhaFichaTecnica('Empresa:', '${_licencaSelecionada['emp_sub']} ${_licencaSelecionada['emp']}'),
                      _buildLinhaFichaTecnica('Usuário:', _licencaSelecionada['user']),
                      _buildLinhaFichaTecnica('Tipo:', _licencaSelecionada['tipo']),
                      _buildLinhaFichaTecnica('Plano:', _licencaSelecionada['plano']),
                      _buildLinhaFichaTecnica('Ativação:', _licencaSelecionada['atv_date']),
                      _buildLinhaFichaTecnica('Vencimento:', _licencaSelecionada['venc']),
                      _buildLinhaFichaTecnica('Valor:', _licencaSelecionada['v_raw']),
                      const Divider(color: Colors.white10, height: 12),
                      const Text('Controle da Licença', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Acesso ao sistema', style: TextStyle(color: Colors.white70, fontSize: 10)), Transform.scale(scale: 0.6, child: Switch(value: _switchAcesso, activeColor: const Color(0xFF00BFA5), onChanged: (v) => setState(() { _switchAcesso = v; _licencaSelecionada['status'] = v ? 'Ativa' : 'Suspensas'; _licencaSelecionada['st_cor'] = v ? const Color(0xFF00BFA5) : Colors.grey; })))]),
                      SizedBox(width: double.infinity, height: 28, child: OutlinedButton(style: OutlinedButton.styleFrom(side: BorderSide(color: _switchAcesso ? Colors.redAccent : const Color(0xFF00BFA5)), foregroundColor: _switchAcesso ? Colors.redAccent : const Color(0xFF00BFA5), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: EdgeInsets.zero), onPressed: () => setState(() { _switchAcesso = !_switchAcesso; _licencaSelecionada['status'] = _switchAcesso ? 'Ativa' : 'Suspensas'; _licencaSelecionada['st_cor'] = _switchAcesso ? const Color(0xFF00BFA5) : Colors.grey; }), child: Text(_switchAcesso ? 'Bloquear Acesso' : 'Liberar Acesso', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)))),
                      const Divider(color: Colors.white10, height: 12),
                      const Text('Ações', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      _buildLinkAcaoRapida(Icons.edit_outlined, 'Editar Licença'),
                      _buildLinkAcaoRapida(Icons.refresh, 'Renovar Licença'),
                      _buildLinkAcaoRapida(Icons.history, 'Histórico da Licença'),
                    ],
                  ),
                ),
              ]
            ],
          ),
        )
      ],
    );
  }

  Widget _buildMiniCard(String t, String v, String sub, Color c, IconData i) => Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Flexible(child: Text(t, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)), Icon(i, size: 12, color: Colors.white24)]), const SizedBox(height: 2), Text(v, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)), Text(sub, style: TextStyle(color: sub.contains('total') || sub.contains('ativas') ? const Color(0xFF00BFA5) : c, fontSize: 8, fontWeight: FontWeight.bold))])));
  Widget _buildBadgeStatusTabela(String s) { final Color col = s == 'Ativa' ? const Color(0xFF00BFA5) : (s == 'A Vencer' ? Colors.orangeAccent : Colors.redAccent); return Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3), decoration: BoxDecoration(color: col.withOpacity(0.12), borderRadius: BorderRadius.circular(4)), child: Text(s == 'Inadimplente' ? 'Inadimp' : s, style: TextStyle(color: col, fontSize: 8, fontWeight: FontWeight.bold))); }
  Widget _buildLinhaFichaTecnica(String l, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: Colors.white38, fontSize: 9)), Expanded(child: Text(v, style: const TextStyle(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.bold), textAlign: TextAlign.end, overflow: TextOverflow.ellipsis))]));
  Widget _buildLinkAcaoRapida(IconData i, String t) => Padding(padding: const EdgeInsets.symmetric(vertical: 3), child: Row(children: [Icon(i, color: const Color(0xFF00BFA5), size: 12), const SizedBox(width: 6), Text(t, style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold))]));
  
  Widget _buildSubAbaTexto(String t) {
    return InkWell(
      onTap: () => setState(() { _subAbaAtiva = t == 'Todas' ? 'Todas' : (t == 'Ativa' ? 'Ativa' : (t == 'Suspensas' ? 'Suspensas' : t)); }),
      child: Padding(padding: const EdgeInsets.only(right: 12), child: Text(t, style: TextStyle(color: _subAbaAtiva == t || (_subAbaAtiva == 'Todas' && t == 'Todas') || (_subAbaAtiva == 'Suspensas' && t == 'Suspensas' && _subAbaAtiva == 'Suspensas') ? const Color(0xFF00BFA5) : Colors.white38, fontSize: 11, fontWeight: _subAbaAtiva == t || (_subAbaAtiva == 'Todas' && t == 'Todas') ? FontWeight.bold : FontWeight.normal))),
    );
  }

  Widget _buildBotaoExportarTabela() => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: const Row(children: [Icon(Icons.download_outlined, color: Colors.white70, size: 10), SizedBox(width: 4), Text('Exportar', style: TextStyle(color: Colors.white70, fontSize: 9))]));
  Widget _buildFiltroDataTop() => Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: const Row(children: [Text('12/08/2026 - 12/08/2026', style: TextStyle(color: Colors.white70, fontSize: 10)), SizedBox(width: 8), Icon(Icons.calendar_today_outlined, color: Colors.white38, size: 12)]));
  Widget _buildBotaoFiltrosIcone() => Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: const Row(children: [Icon(Icons.tune_outlined, color: Colors.white70, size: 14), SizedBox(width: 6), Text('Filtros', style: TextStyle(color: Colors.white70, fontSize: 10))]));
  Widget _buildBotaoNovaLicencaTeal() => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), decoration: BoxDecoration(color: const Color(0xFF00BFA5), borderRadius: BorderRadius.circular(4)), child: const Row(children: [Icon(Icons.add, color: Colors.black, size: 14), SizedBox(width: 4), Text('Nova Licença', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold))]));
  Widget _buildBotaoFiltroPlanoDropdown() => PopupMenuButton<String>(initialValue: _planoSelecionadoFiltro, onSelected: (String v) => setState(() { _planoSelecionadoFiltro = v; }), itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[const PopupMenuItem<String>(value: 'Todos os planos', child: Text('Todos os planos', style: TextStyle(fontSize: 11))), const PopupMenuItem<String>(value: 'Turismo Pro', child: Text('Turismo Pro', style: TextStyle(fontSize: 11))), const PopupMenuItem<String>(value: 'Turismo Premium', child: Text('Turismo Premium', style: TextStyle(fontSize: 11))), const PopupMenuItem<String>(value: 'Turismo Básico', child: Text('Turismo Básico', style: TextStyle(fontSize: 11)))], child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: Row(children: [Text(_planoSelecionadoFiltro, style: const TextStyle(color: Colors.white70, fontSize: 9)), const SizedBox(width: 6), const Icon(Icons.expand_more, color: Colors.white38, size: 12)])));
  Widget _buildPaginacaoRodape() => Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Mostrando 1 a 10 de 165 licenças', style: TextStyle(color: Colors.white38, fontSize: 9)), const SizedBox(width: 16), Row(children: [const Icon(Icons.chevron_left, color: Colors.white38, size: 14), const SizedBox(width: 6), Container(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), decoration: BoxDecoration(color: const Color(0xFF00BFA5), borderRadius: BorderRadius.circular(2)), child: const Text('1', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.bold))), const SizedBox(width: 6), const Text('2', style: TextStyle(color: Colors.white38, fontSize: 9)), const SizedBox(width: 6), const Text('3', style: TextStyle(color: Colors.white38, fontSize: 9)), const SizedBox(width: 6), const Text('...', style: TextStyle(color: Colors.white38, fontSize: 9)), const SizedBox(width: 6), const Text('17', style: TextStyle(color: Colors.white38, fontSize: 9)), const SizedBox(width: 6), const Icon(Icons.chevron_right, color: Colors.white70, size: 16)])]);
}
