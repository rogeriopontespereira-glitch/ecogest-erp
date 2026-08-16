import 'package:flutter/material.dart';

class AbaTerminais extends StatefulWidget {
  const AbaTerminais({super.key});

  @override
  State<AbaTerminais> createState() => _AbaTerminaisState();
}

class _AbaTerminaisState extends State<AbaTerminais> {
  // 🎛️ MOTORES DE FILTRAGEM LOCAL INTEGRADOS
  String _subAbaAtiva = 'Todos';
  String _empresaFiltroSelecionada = 'Todas as empresas';

  // 🎛️ MOTOR DE PAGINAÇÃO INDUSTRIAL TRAVADA
  int _itensPorPagina = 5;
  int _paginaAtual = 1;

  late Map<String, dynamic> _terminalSelecionado;

  final List<Map<String, dynamic>> _terminaisReal = [
    {'id': 'CENTRAL-001', 'hash': '8f4a2afie', 'emp': 'Agência Sol Turismo', 'tipo': 'Central (PC)', 'isPc': true, 'user': 'Central', 'status': 'Online', 'lic': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'conn': '16/08/2026 08:42:15', 'ip': '187.72.123.1', 'disp': 'Dell OptiPlex', 'so': 'Windows 11', 'ver': '2.1.8', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'MOBILE-001', 'hash': '7c3fb938', 'emp': 'Agência Sol Turismo', 'tipo': 'Mobile', 'isPc': false, 'user': 'João Silva', 'status': 'Online', 'lic': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'conn': '16/08/2026 08:40:11', 'ip': '187.72.123.2', 'disp': 'Motorola G54', 'so': 'Android 14', 'ver': '2.1.8', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'MOBILE-002', 'hash': '2cde8991', 'emp': 'Agência Sol Turismo', 'tipo': 'Mobile', 'isPc': false, 'user': 'Maria Santos', 'status': 'Online', 'lic': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'conn': '16/08/2026 08:38:50', 'ip': '187.72.123.3', 'disp': 'Xiaomi Redmi 13', 'so': 'Android 13', 'ver': '2.1.8', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'MOBILE-003', 'hash': '94fa7cb0', 'emp': 'Agência Sol Turismo', 'tipo': 'Mobile', 'isPc': false, 'user': 'Carlos Lima', 'status': 'Offline', 'lic': 'Vencida', 'venc': '10/08/2026', 'venc_sub': 'Venceu há 6 dias', 'conn': '15/08/2026 18:22:10', 'ip': '187.72.123.45', 'disp': 'Samsung Galaxy A14', 'so': 'Android 13', 'ver': '2.1.8', 'st_cor': Colors.redAccent},
  ];
  final List<Map<String, dynamic>> _terminaisRealParte2 = [
    {'id': 'MOBILE-004', 'hash': '81ffd70d4', 'emp': 'Turismo Brasil', 'tipo': 'Mobile', 'isPc': false, 'user': 'Pedro Alves', 'status': 'Offline', 'lic': 'Ativa', 'venc': '18/08/2026', 'venc_sub': 'Em 2 dias', 'conn': '14/08/2026 14:12:33', 'ip': '187.72.123.4', 'disp': 'Samsung S23', 'so': 'Android 14', 'ver': '2.1.7', 'st_cor': Colors.orangeAccent},
    {'id': 'CENTRAL-002', 'hash': 'b3c66be1', 'emp': 'Turismo Brasil', 'tipo': 'Central (PC)', 'isPc': true, 'user': 'Central', 'status': 'Online', 'lic': 'Ativa', 'venc': '18/08/2026', 'venc_sub': 'Em 2 dias', 'conn': '16/08/2026 08:41:05', 'ip': '187.72.123.5', 'disp': 'HP ProDesk', 'so': 'Windows 10', 'ver': '2.1.8', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'MOBILE-011', 'hash': '1fa2bc3c', 'emp': 'Passeios RN', 'tipo': 'Mobile', 'isPc': false, 'user': 'Lucas Costa', 'status': 'Online', 'lic': 'Ativa', 'venc': '16/08/2026', 'venc_sub': 'Vence hoje', 'conn': '16/08/2026 08:35:45', 'ip': '187.72.123.6', 'disp': 'Realme C55', 'so': 'Android 13', 'ver': '2.1.8', 'st_cor': const Color(0xFF00BFA5)},
    {'id': 'MOBILE-012', 'hash': '5c617abb', 'emp': 'Passeios RN', 'tipo': 'Mobile', 'isPc': false, 'user': 'Ana Paula', 'status': 'Bloque.', 'lic': 'Inadimp', 'venc': '08/08/2026', 'venc_sub': 'Venceu há 8 dias', 'conn': '09/08/2026 16:20:10', 'ip': '187.72.123.7', 'disp': 'Motorola Edge 40', 'so': 'Android 14', 'ver': '2.1.6', 'st_cor': Colors.redAccent},
  ];

  @override
  void initState() {
    super.initState();
    _terminaisReal.addAll(_terminaisRealParte2);
    _terminalSelecionado = _terminaisReal[0]; 
  }

  @override
  Widget build(BuildContext context) {
    // 🔍 ALGORITMO COMBINADO: Sub-abas de navegação + Seletor de empresas
    final List<Map<String, dynamic>> listaFiltradaMacro = _terminaisReal.where((t) {
      final bool matchEmpresa = _empresaFiltroSelecionada == 'Todas as empresas' || t['emp'] == _empresaFiltroSelecionada;
      bool matchAba = true;
      if (_subAbaAtiva == 'Centrais (PC)') matchAba = t['isPc'] == true;
      if (_subAbaAtiva == 'Mobiles') matchAba = t['isPc'] == false;
      if (_subAbaAtiva == 'Ativos') matchAba = t['lic'] == 'Ativa';
      if (_subAbaAtiva == 'Offline') matchAba = t['status'] == 'Offline';
      if (_subAbaAtiva == 'Vencidos') matchAba = t['lic'] == 'Vencida';
      if (_subAbaAtiva == 'Bloqueados') matchAba = t['status'] == 'Bloque.';
      return matchEmpresa && matchAba;
    }).toList();
    // 🧮 CALCULO DINÂMICO DE PAGINAÇÃO DA GRADE
    final int totalFiltrados = listaFiltradaMacro.length;
    final int totalPaginas = (totalFiltrados / _itensPorPagina).ceil() == 0 ? 1 : (totalFiltrados / _itensPorPagina).ceil();
    if (_paginaAtual > totalPaginas) _paginaAtual = totalPaginas;

    final int indiceInicial = (_paginaAtual - 1) * _itensPorPagina;
    int indiceFinal = indiceInicial + _itensPorPagina;
    if (indiceFinal > totalFiltrados) indiceFinal = totalFiltrados;

    final List<Map<String, dynamic>> listaPaginadaExibida = totalFiltrados == 0 ? [] : listaFiltradaMacro.sublist(indiceInicial, indiceFinal);

    // CONTADORES REATIVOS DE DISPARO MACRO
    final String cPcs = _terminaisReal.where((t) => t['isPc'] == true && t['status'] == 'Online').length.toString();
    final String cTot = _terminaisReal.length.toString();
    final String cAtv = _terminaisReal.where((t) => t['lic'] == 'Ativa').length.toString();
    final String cOff = _terminaisReal.where((t) => t['status'] == 'Offline').length.toString();
    final String cVenc = _terminaisReal.where((t) => t['lic'] == 'Vencida').length.toString();
    final String cBloq = _terminaisReal.where((t) => t['status'] == 'Bloque.').length.toString();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Terminais', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                const Text('Veja e gerencie todos os terminais (Centrais e Mobiles) de todas as empresas.', style: TextStyle(color: Colors.white38, fontSize: 10)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _buildMiniCard('Centrais (PC)', cPcs, 'Online na rede', const Color(0xFF00BFA5), Icons.computer_outlined),
                    const SizedBox(width: 6),
                    _buildMiniCard('Terminais', cTot, '$cAtv ativos', const Color(0xFF00BFA5), Icons.phone_android_outlined),
                    const SizedBox(width: 6),
                    _buildMiniCard('Ativos', cAtv, 'Licença operando', const Color(0xFF00BFA5), Icons.check_circle_outline),
                    const SizedBox(width: 6),
                    _buildMiniCard('Offline', cOff, 'Sem ping de sinal', Colors.orangeAccent, Icons.access_time),
                    const SizedBox(width: 6),
                    _buildMiniCard('Vencidos', cVenc, 'Bloqueio iminente', Colors.redAccent, Icons.error_outline),
                    const SizedBox(width: 6),
                    _buildMiniCard('Bloqueados', cBloq, 'Sinal derrubado', Colors.grey, Icons.lock_outline),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildSubAbaTexto('Todos'),
                    _buildSubAbaTexto('Centrais (PC)'),
                    _buildSubAbaTexto('Mobiles'),
                    _buildSubAbaTexto('Ativos'),
                    _buildSubAbaTexto('Offline'),
                    _buildSubAbaTexto('Vencidos'),
                    _buildSubAbaTexto('Bloqueados'),
                    const SizedBox(width: 16), 
                    // ⚡ ELEVADO A POPUPMENUBUTTON: O filtro agora gerencia as empresas cadastradas reativamente!
                    PopupMenuButton<String>(
                      color: const Color(0xFF141416),
                      onSelected: (val) => setState(() { _empresaFiltroSelecionada = val; _paginaAtual = 1; }),
                      itemBuilder: (ctx) => [
                        const PopupMenuItem(value: 'Todas as empresas', child: Text('Todas as empresas', style: TextStyle(color: Colors.white, fontSize: 10))),
                        const PopupMenuItem(value: 'Agência Sol Turismo', child: Text('Agência Sol Turismo', style: TextStyle(color: Colors.white, fontSize: 10))),
                        const PopupMenuItem(value: 'Turismo Brasil', child: Text('Turismo Brasil', style: TextStyle(color: Colors.white, fontSize: 10))),
                        const PopupMenuItem(value: 'Passeios RN', child: Text('Passeios RN', style: TextStyle(color: Colors.white, fontSize: 10))),
                      ],
                      child: _buildBotaoFiltroTabela(_empresaFiltroSelecionada),
                    ),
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
                            Expanded(flex: 3, child: Text('Terminal', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            Expanded(flex: 3, child: Text('Empresa', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            Expanded(flex: 2, child: Text('Tipo', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            Expanded(flex: 2, child: Text('Usuário', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            Expanded(flex: 2, child: Text('Status', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            Expanded(flex: 2, child: Text('Licença', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                            Expanded(flex: 2, child: Text('Vencimento', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            Expanded(flex: 2, child: Text('Última conexão', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            SizedBox(width: 35, child: Text('Ações', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                          ],
                        ),
                      ),
                      const Divider(color: Colors.white10, height: 1),
                      ListView.separated(
                        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                        itemCount: listaPaginadaExibida.length,
                        separatorBuilder: (context, index) => const Divider(color: Colors.white10, height: 1),
                        itemBuilder: (context, index) {
                          final term = listaPaginadaExibida[index];
                          final bool isClicado = _terminalSelecionado['hash'] == term['hash'];
                          return InkWell(
                            onTap: () => setState(() => _terminalSelecionado = term),
                            child: Container(
                              color: isClicado ? Colors.white.withOpacity(0.04) : Colors.transparent,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              child: Row(
                                children: [
                                  Expanded(flex: 3, child: Row(children: [Icon(term['isPc'] ? Icons.computer : Icons.phone_android, color: term['isPc'] ? Colors.blueAccent : (term['status'] == 'Online' ? const Color(0xFF00BFA5) : term['st_cor']), size: 14), const SizedBox(width: 6), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(term['id'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), Text('ID: ${term['hash']}', style: const TextStyle(color: Colors.white24, fontSize: 9))]))])),
                                  Expanded(flex: 3, child: Text(term['emp'], style: const TextStyle(color: Colors.white70, fontSize: 11), overflow: TextOverflow.ellipsis)),
                                  Expanded(flex: 2, child: Text(term['tipo'], style: TextStyle(color: term['isPc'] ? Colors.blueAccent : const Color(0xFF00BFA5), fontSize: 11, fontWeight: FontWeight.bold))),
                                  Expanded(flex: 2, child: Text(term['user'], style: const TextStyle(color: Colors.white70, fontSize: 11))),
                                  Expanded(flex: 2, child: Row(children: [Container(width: 5, height: 5, decoration: BoxDecoration(color: term['status'] == 'Online' ? const Color(0xFF00BFA5) : term['st_cor'], shape: BoxShape.circle)), const SizedBox(width: 4), Text(term['status'], style: TextStyle(color: term['status'] == 'Online' ? const Color(0xFF00BFA5) : term['st_cor'], fontSize: 11, fontWeight: FontWeight.bold))])),
                                  Expanded(flex: 2, child: Center(child: _buildBadgeLicenca(term['lic']))),
                                  Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(term['venc'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), Text(term['venc_sub'], style: TextStyle(color: term['lic'] == 'Vencida' || term['lic'] == 'Inadimp' ? Colors.redAccent : Colors.orangeAccent, fontSize: 8, fontWeight: FontWeight.bold))])),
                                  Expanded(flex: 2, child: Text(term['conn'], style: const TextStyle(color: Colors.white38, fontSize: 10))),
                                  const SizedBox(width: 35, child: Icon(Icons.more_vert, color: Colors.white24, size: 14)),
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
                _buildPaginacaoRodape(totalFiltrados, totalPaginas, indiceInicial, indiceFinal),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 190, margin: const EdgeInsets.only(top: 42), padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(_terminalSelecionado['id'], style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900)), Container(padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2), decoration: BoxDecoration(color: _terminalSelecionado['st_cor'].withOpacity(0.12), borderRadius: BorderRadius.circular(4)), child: Text(_terminalSelecionado['lic'], style: TextStyle(color: _terminalSelecionado['st_cor'], fontSize: 8, fontWeight: FontWeight.bold)))]),
              const SizedBox(height: 2), Text('ID: ${_terminalSelecionado['hash']}', style: const TextStyle(color: Colors.white24, fontSize: 9)),
              const Divider(color: Colors.white10, height: 12),
              _buildLinhaFichaTecnica('Empresa', _terminalSelecionado['emp']), _buildLinhaFichaTecnica('Usuário', _terminalSelecionado['user']), _buildLinhaFichaTecnica('Tipo', _terminalSelecionado['tipo']), _buildLinhaFichaTecnica('Sistema', _terminalSelecionado['isPc'] ? 'Desktop' : 'Mobile'), _buildLinhaFichaTecnica('Versão', _terminalSelecionado['ver']), _buildLinhaFichaTecnica('Conexão', _terminalSelecionado['conn']), _buildLinhaFichaTecnica('IP', _terminalSelecionado['ip']), _buildLinhaFichaTecnica('Disp.', _terminalSelecionado['disp']), _buildLinhaFichaTecnica('SO', _terminalSelecionado['so']),
              const Divider(color: Colors.white10, height: 12),
              const Text('Licença', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Plano', style: TextStyle(color: Colors.white70, fontSize: 10)), Text(_terminalSelecionado['isPc'] ? 'Corp PC' : 'Pro Mobile', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Venc.', style: TextStyle(color: Colors.white70, fontSize: 10)), Text(_terminalSelecionado['venc'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))]),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Valor', style: TextStyle(color: Colors.white70, fontSize: 10)), Text(_terminalSelecionado['isPc'] ? 'R\$ 49,90' : 'R\$ 39,90', style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold))]),
              const Divider(color: Colors.white10, height: 12),
              // ⚡ BOTÃO REATIVO ATIVAR: Destrava o sinal na hora
              SizedBox(width: double.infinity, height: 30, child: ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: EdgeInsets.zero), onPressed: () => setState(() { _terminalSelecionado['lic'] = 'Ativa'; _terminalSelecionado['status'] = 'Online'; _terminalSelecionado['st_cor'] = const Color(0xFF00BFA5); }), icon: const Icon(Icons.verified_user_outlined, size: 12), label: const Text('Ativar Terminal', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)))),
              const SizedBox(height: 4),
              // ⚡ BOTÃO REATIVO BLOQUEAR: Derruba a licença e bota a tag vermelha no mesmo instante
              SizedBox(width: double.infinity, height: 30, child: OutlinedButton.icon(style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.redAccent), foregroundColor: Colors.redAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: EdgeInsets.zero), onPressed: () => setState(() { _terminalSelecionado['lic'] = 'Inadimp'; _terminalSelecionado['status'] = 'Bloque.'; _terminalSelecionado['st_cor'] = Colors.redAccent; }), icon: const Icon(Icons.block_flipped, size: 12), label: const Text('Bloquear Terminal', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)))),
              const SizedBox(height: 4),
              const Center(child: Text('Ver histórico', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold))),
            ],
          ),
        ),
      ],
    );
  }

  // ELEMENTOS AUXILIARES VETORIAIS REATIVADOS DE ACORDO COM O GABARITO DE EXCELÊNCIA
  Widget _buildMiniCard(String t, String v, String sub, Color c, IconData i) => Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Flexible(child: Text(t, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)), Icon(i, size: 12, color: Colors.white24)]), const SizedBox(height: 2), Text(v, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)), Text(sub, style: TextStyle(color: sub.contains('ativos') || sub.contains('total') || sub.contains('online') ? const Color(0xFF00BFA5) : c, fontSize: 8, fontWeight: FontWeight.bold))])));
  Widget _buildBadgeLicenca(String s) => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3), decoration: BoxDecoration(color: (s == 'Ativa' ? const Color(0xFF00BFA5) : Colors.redAccent).withOpacity(0.12), borderRadius: BorderRadius.circular(4)), child: Text(s == 'Inadimplente' ? 'Inadimp' : s, style: TextStyle(color: s == 'Ativa' ? const Color(0xFF00BFA5) : Colors.redAccent, fontSize: 8, fontWeight: FontWeight.bold)));
  Widget _buildLinhaFichaTecnica(String l, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 3.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: Colors.white38, fontSize: 9)), Expanded(child: Text(v, style: const TextStyle(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.bold), textAlign: TextAlign.end, overflow: TextOverflow.ellipsis))]));
  
  // ⚡ REATIVO: As sub-abas agora alternam o estado local ao clicar e filtram a lista na hora!
  Widget _buildSubAbaTexto(String t) {
    final bool isAtiva = _subAbaAtiva == t;
    return InkWell(
      onTap: () => setState(() { _subAbaAtiva = t; _paginaAtual = 1; }),
      child: Padding(padding: const EdgeInsets.only(right: 12), child: Text(t, style: TextStyle(color: isAtiva ? const Color(0xFF00BFA5) : Colors.white38, fontSize: 11, fontWeight: isAtiva ? FontWeight.bold : FontWeight.normal))),
    );
  }

  Widget _buildBotaoFiltroTabela(String t) => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: Row(children: [Text(t, style: const TextStyle(color: Colors.white70, fontSize: 9)), const SizedBox(width: 6), const Icon(Icons.expand_more, color: Colors.white38, size: 12)]));
  Widget _buildBotaoExportarTabela() => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: const Row(children: [Icon(Icons.download_outlined, color: Colors.white70, size: 10), SizedBox(width: 4), Text('Exportar', style: TextStyle(color: Colors.white70, fontSize: 9))]));
  
  // ⚡ REATIVO: Paginação calcula a cota travada e as setas pulam os registros
  Widget _buildPaginacaoRodape(int totalF, int totalP, int incI, int incF) => Padding(padding: const EdgeInsets.symmetric(horizontal: 10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Row(children: [const Text('Exibir: ', style: TextStyle(color: Colors.white38, fontSize: 9)), DropdownButton<int>(value: _itensPorPagina, dropdownColor: const Color(0xFF141416), style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 9, fontWeight: FontWeight.bold), icon: const Icon(Icons.arrow_drop_down, color: Colors.white38, size: 12), underline: const SizedBox(), items: [5, 10, 30].map((int q) => DropdownMenuItem<int>(value: q, child: Text('$q linhas'))).toList(), onChanged: (int? nV) => setState(() { _itensPorPagina = nV!; _paginaAtual = 1; }))]), Text(totalF == 0 ? 'Nenhum registro encontrado' : 'Mostrando ${incI + 1} a $incF de $totalF terminais (Pág $_paginaAtual/$totalP)', style: const TextStyle(color: Colors.white38, fontSize: 9)), Row(children: [IconButton(icon: Icon(Icons.chevron_left, color: _paginaAtual > 1 ? const Color(0xFF00BFA5) : Colors.white10, size: 14), onPressed: _paginaAtual > 1 ? () => setState(() => _paginaAtual--) : null), IconButton(icon: Icon(Icons.chevron_right, color: _paginaAtual < totalP ? const Color(0xFF00BFA5) : Colors.white10, size: 14), onPressed: _paginaAtual < totalP ? () => setState(() => _paginaAtual++) : null)])]));
}
