import 'package:flutter/material.dart';

class AbaEmpresas extends StatefulWidget {
  const AbaEmpresas({super.key});

  @override
  State<AbaEmpresas> createState() => _AbaEmpresasState();
}

class _AbaEmpresasState extends State<AbaEmpresas> {
  final _nomeController = TextEditingController();
  final _cnpjController = TextEditingController();
  final _buscaController = TextEditingController();
  
  String _segmentoSelecionado = 'Turismo';
  String _planoSelecionado = 'Turismo Pro';
  String _metodoSelecionado = 'PIX';
  String _statusFiltroSelecionado = 'Todos os status';

  // 🎛️ SELETOR DE DOCUMENTO: Controla se o registro mestre é CNPJ ou MEI
  String _tipoDocumento = 'CNPJ';

  int _itensPorPagina = 5;
  int _paginaAtual = 1;

  final String _dataAtivacao = '16/08/2026';
  final String _dataVencimento = '15/09/2026';

  final List<Map<String, dynamic>> _listaEmpresas = [
    {'sigla': 'AS', 'nome': 'Agência Sol Turismo', 'cnpj': '12.345.678/0001-90', 'plano': 'Turismo Pro', 'central': 'CENTRAL-001', 'c_status': 'Online', 'term_tot': 15, 'term_atv': 14, 'status': 'Ativa', 'venc': '15/08/2026', 'venc_sub': 'Em 3 dias', 'cor': const Color(0xFF0D47A1)},
    {'sigla': 'TB', 'nome': 'Turismo Brasil', 'cnpj': '23.456.789/0001-91', 'plano': 'Turismo Premium', 'central': 'CENTRAL-002', 'c_status': 'Online', 'term_tot': 20, 'term_atv': 18, 'status': 'Ativa', 'venc': '18/08/2026', 'venc_sub': 'Em 6 dias', 'cor': const Color(0xFFC62828)},
    {'sigla': 'PR', 'nome': 'Passeios RN', 'cnpj': '34.567.890/0001-92', 'plano': 'Turismo Básico', 'central': 'CENTRAL-003', 'c_status': 'Online', 'term_tot': 8, 'term_atv': 7, 'status': 'Ativa', 'venc': '10/08/2026', 'venc_sub': 'Vence hoje', 'cor': const Color(0xFF1565C0)},
    {'sigla': 'AV', 'nome': 'Aventura Viagens', 'cnpj': '45.678.901/0001-93', 'plano': 'Turismo Pro', 'central': 'CENTRAL-004', 'c_status': 'Online', 'term_tot': 12, 'term_atv': 12, 'status': 'Ativa', 'venc': '20/08/2026', 'venc_sub': 'Em 8 dias', 'cor': const Color(0xFF1A237E)},
  ];
  final List<Map<String, dynamic>> _listaEmpresasParte2 = [
    {'sigla': 'ET', 'nome': 'Explorar Turismo', 'cnpj': '45.678.901/0001-94', 'plano': 'Turismo Básico', 'central': 'CENTRAL-005', 'c_status': 'Offline', 'term_tot': 6, 'term_atv': 3, 'status': 'Suspensa', 'venc': '05/08/2026', 'venc_sub': 'Atrasado', 'cor': const Color(0xFFD84315)},
    {'sigla': 'VM', 'nome': 'Viagem Maravilha', 'cnpj': '67.890.123/0001-95', 'plano': 'Turismo Premium', 'central': 'CENTRAL-006', 'c_status': 'Online', 'term_tot': 25, 'term_atv': 24, 'status': 'Ativa', 'venc': '22/08/2026', 'venc_sub': 'Em 10 dias', 'cor': const Color(0xFF2E7D32)},
    {'sigla': 'BS', 'nome': 'Brasil Turismo', 'cnpj': '78.901.234/0001-96', 'plano': 'Turismo Pro', 'central': 'CENTRAL-007', 'c_status': 'Online', 'term_tot': 10, 'term_atv': 9, 'status': 'Ativa', 'venc': '12/08/2026', 'venc_sub': 'Em 1 dia', 'cor': const Color(0xFF00695C)},
    {'sigla': 'NT', 'nome': 'Nordeste Tours', 'cnpj': '89.012.345/0001-97', 'plano': 'Turismo Básico', 'central': 'CENTRAL-008', 'c_status': 'Offline', 'term_tot': 5, 'term_atv': 0, 'status': 'Inadimplente', 'venc': '01/08/2026', 'venc_sub': 'Atrasado', 'cor': const Color(0xFFC2185B)},
  ];

  final List<String> _listaSegmentos = ['Turismo', 'Restaurante'];
  // RECALIBRADO: MEI removido dos planos e devolvido à categoria correta de documento
  final List<String> _listaPlanos = ['Turismo Básico', 'Turismo Pro', 'Turismo Premium', 'Turismo Enterprise'];
  final List<String> _listaMetodos = ['PIX', 'VISA', 'MASTER', 'BOLETO'];

  @override
  void initState() {
    super.initState();
    _listaEmpresas.addAll(_listaEmpresasParte2);
    _buscaController.addListener(() {
      setState(() { _paginaAtual = 1; });
    });
  }

  // 🔒 ALGORITMO HÍBRIDO: Mascara CNPJ (14 dig) ou CPF do MEI (11 dig) em tempo real
  String _aplicarMascaraCnpj(String texto) {
    String num = texto.replaceAll(RegExp(r'[^0-9]'), '');
    if (_tipoDocumento == 'MEI') {
      if (num.length > 11) num = num.substring(0, 11);
      if (num.length <= 3) return num;
      if (num.length <= 6) return '${num.substring(0, 3)}.${num.substring(3)}';
      if (num.length <= 9) return '${num.substring(0, 3)}.${num.substring(3, 6)}.${num.substring(6)}';
      return '${num.substring(0, 3)}.${num.substring(3, 6)}.${num.substring(6, 9)}-${num.substring(9)}';
    } else {
      if (num.length > 14) num = num.substring(0, 14);
      if (num.length <= 2) return num;
      if (num.length <= 5) return '${num.substring(0, 2)}.${num.substring(2)}';
      if (num.length <= 8) return '${num.substring(0, 2)}.${num.substring(2, 5)}.${num.substring(5)}';
      if (num.length <= 12) return '${num.substring(0, 2)}.${num.substring(2, 5)}.${num.substring(5, 8)}/${num.substring(8)}';
      return '${num.substring(0, 2)}.${num.substring(2, 5)}.${num.substring(5, 8)}/${num.substring(8, 12)}-${num.substring(12)}';
    }
  }
  void _processarCliqueCadastrarEmpresa() {
    final numLimpo = _cnpjController.text.replaceAll(RegExp(r'[^0-9]'), '');
    final int tamEsperado = _tipoDocumento == 'MEI' ? 11 : 14;
    if (_nomeController.text.isEmpty || numLimpo.length != tamEsperado) return;

    setState(() {
      final String emp = _nomeController.text;
      final int n = _listaEmpresas.length + 1;
      final String siglaCalc = emp.length >= 2 ? emp.substring(0, 2).toUpperCase() : emp.toUpperCase();

      _listaEmpresas.insert(0, {
        'sigla': siglaCalc, 'nome': emp, 'cnpj': _cnpjController.text, 'plano': _planoSelecionado,
        'central': 'CENTRAL-00$n', 'c_status': 'Online', 'term_tot': _tipoDocumento == 'MEI' ? 2 : 10, 'term_atv': 0,
        'status': 'Ativa', 'venc': _dataVencimento, 'venc_sub': 'Em 30 dias', 'cor': const Color(0xFF00BFA5)
      });

      _paginaAtual = 1;
      _nomeController.clear(); _cnpjController.clear();
    });
  }

  void _abrirCardNovaEmpresa() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setPopupState) => AlertDialog(
          backgroundColor: const Color(0xFF141416),
          contentPadding: const EdgeInsets.all(12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6), side: const BorderSide(color: Colors.white10)),
          content: SizedBox(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Nova Empresa', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                const Divider(color: Colors.white10, height: 12),
                _buildCampoTexto('Empresa:', _nomeController, 'Nome do estabelecimento'),
                
                // 🔒 SELETOR INDUSTRIAL: Permite escolher a categoria do documento antes de preencher
                const SizedBox(height: 4),
                const Text('Categoria de Registro:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Row(
                  children: ['CNPJ', 'MEI'].map((tipo) {
                    final bool isSel = _tipoDocumento == tipo;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setPopupState(() { _tipoDocumento = tipo; _cnpjController.clear(); }),
                        child: Container(
                          height: 24, margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(color: isSel ? const Color(0xFF00BFA5) : const Color(0xFF1A1A1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)),
                          alignment: Alignment.center,
                          child: Text(tipo, style: TextStyle(color: isSel ? Colors.black : Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 4),

                _buildCampoTexto(_tipoDocumento == 'MEI' ? 'CPF do MEI:' : 'CNPJ:', _cnpjController, _tipoDocumento == 'MEI' ? 'Digite o CPF do MEI...' : 'Digite o CNPJ da empresa...'),
                const SizedBox(height: 4),
                const Text('Tipo de Segmento do Estabelecimento:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                _buildDropdownGenerico(_segmentoSelecionado, _listaSegmentos, (val) => setPopupState(() => _segmentoSelecionado = val!)),
                const SizedBox(height: 4),
                const Text('Plano:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                _buildDropdownGenerico(_planoSelecionado, _listaPlanos, (val) => setPopupState(() => _planoSelecionado = val!)),
                const SizedBox(height: 4),
                const Text('Forma de Pagamento:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                _buildDropdownGenerico(_metodoSelecionado, _listaMetodos, (val) => setPopupState(() => _metodoSelecionado = val!)),
                const Divider(color: Colors.white10, height: 14),
                _buildLinhaFichaCard('Central Pc:', 'PC-CTR-00X (Auto Gerado)', const Color(0xFF00BFA5)),
                _buildLinhaFichaCard('Terminais:', _segmentoSelecionado == 'Turismo' ? '05 Vendas e 5 de Motoristas tbm' : '05 Comandas e 5 de Pedidos tbm', Colors.orangeAccent),
                _buildLinhaFichaCard('Licença:', 'ID Único para outra página', Colors.blueAccent),
                _buildLinhaFichaCard('Valor do Plano:', 'R\$ 399,90', const Color(0xFF00BFA5)),
                _buildLinhaFichaCard('Tipo de Assinatura:', 'Mensal', Colors.purpleAccent),
                _buildLinhaFichaCard('ID de Pagamento:', '#PG-00034X', Colors.white60),
                _buildLinhaFichaCard('Data da Ativação:', _dataAtivacao, Colors.white),
                _buildLinhaFichaCard('Vencimento:', _dataVencimento, Colors.redAccent),
                const Divider(color: Colors.white10, height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(height: 22, child: OutlinedButton(style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))), onPressed: () { _nomeController.clear(); _cnpjController.clear(); Navigator.pop(context); }, child: const Text('Cancelar', style: TextStyle(color: Colors.white38, fontSize: 9)))),
                    const SizedBox(width: 6),
                    SizedBox(height: 22, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: const EdgeInsets.symmetric(horizontal: 10)), onPressed: () { _processarCliqueCadastrarEmpresa(); Navigator.pop(context); }, child: const Text('Cadastrar', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.bold)))),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> listaFiltradaTotal = _listaEmpresas.where((e) {
      final String termo = _buscaController.text.toLowerCase();
      final bool matchesTexto = e['nome'].toString().toLowerCase().contains(termo) || e['cnpj'].toString().contains(termo);
      final bool matchesStatus = _statusFiltroSelecionado == 'Todos os status' || e['status'] == _statusFiltroSelecionado;
      return matchesTexto && matchesStatus;
    }).toList();

    final int totalFiltrados = listaFiltradaTotal.length;
    final int totalPaginas = (totalFiltrados / _itensPorPagina).ceil() == 0 ? 1 : (totalFiltrados / _itensPorPagina).ceil();
    if (_paginaAtual > totalPaginas) _paginaAtual = totalPaginas;

    final int indiceInicial = (_paginaAtual - 1) * _itensPorPagina;
    int indiceFinal = indiceInicial + _itensPorPagina;
    if (indiceFinal > totalFiltrados) indiceFinal = totalFiltrados;

    final List<Map<String, dynamic>> listaPaginadaExibida = totalFiltrados == 0 ? [] : listaFiltradaTotal.sublist(indiceInicial, indiceFinal);

    final String totEmp = _listaEmpresas.length.toString();
    final String totAtv = _listaEmpresas.where((e) => e['status'] == 'Ativa').length.toString();
    final String totInad = _listaEmpresas.where((e) => e['status'] == 'Inadimplente').length.toString();
    final String totSusp = _listaEmpresas.where((e) => e['status'] == 'Suspensa').length.toString();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Empresas', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(height: 2),
                        Text('Gerencie todas as empresas e seus sistemas', style: TextStyle(color: Colors.white38, fontSize: 11)),
                      ],
                    ),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12)),
                          onPressed: _abrirCardNovaEmpresa,
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Nova Empresa', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        )
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildMiniCard('Total de Empresas', totEmp, '$totAtv ativas', const Color(0xFF00BFA5), Icons.business_outlined),
                    const SizedBox(width: 8),
                    _buildMiniCard('Empresas Ativas', totAtv, 'Operando em nuvem', const Color(0xFF00BFA5), Icons.check_circle_outline),
                    const SizedBox(width: 8),
                    _buildMiniCard('A vencer (7 dias)', '7', 'R\$ 1.430,00', Colors.orangeAccent, Icons.access_time),
                    const SizedBox(width: 8),
                    _buildMiniCard('Inadimplentes', totInad, 'R\$ 980,00', Colors.redAccent, Icons.error_outline),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: const BorderRadius.vertical(top: Radius.circular(6)), border: Border.all(color: Colors.white10)),
                  child: Row(
                    children: [
                      PopupMenuButton<String>(
                        color: const Color(0xFF141416),
                        onSelected: (String novoStatus) => setState(() { _statusFiltroSelecionado = novoStatus; _paginaAtual = 1; }),
                        itemBuilder: (context) => [
                          const PopupMenuItem(value: 'Todos os status', child: Text('Ver Todos', style: TextStyle(color: Colors.white, fontSize: 11))),
                          const PopupMenuItem(value: 'Ativa', child: Text('Ativas', style: TextStyle(color: Colors.white, fontSize: 11))),
                          const PopupMenuItem(value: 'Suspensa', child: Text('Suspensas', style: TextStyle(color: Colors.white, fontSize: 11))),
                          const PopupMenuItem(value: 'Inadimplente', child: Text('Inadimplentes', style: TextStyle(color: Colors.white, fontSize: 11))),
                        ],
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: const Color(0xFF1C1C1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)),
                          child: Row(
                            children: [
                              Text(_statusFiltroSelecionado, style: const TextStyle(color: Colors.white70, fontSize: 11)),
                              const SizedBox(width: 20),
                              const Icon(Icons.expand_more, color: Colors.white38, size: 14),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: _buildCampoBuscaTabela()),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: const BorderRadius.vertical(bottom: Radius.circular(6)), border: Border.all(color: Colors.white10, width: 1)),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        child: Row(
                          children: [
                            const Expanded(flex: 3, child: Text('Empresa', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            const Expanded(flex: 2, child: Text('Plano', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            const Expanded(flex: 2, child: Text('Central (PC)', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            const Expanded(flex: 1, child: Text('Terminais', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                            const Expanded(flex: 2, child: Text('Status', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                            const Expanded(flex: 2, child: Text('Próximo vencimento', style: TextStyle(color: Colors.white38, fontSize: 10))),
                            const SizedBox(width: 30, child: Text('Ações', style: TextStyle(color: Colors.white38, fontSize: 10), textAlign: TextAlign.center)),
                          ],
                        ),
                      ),
                      const Divider(color: Colors.white10, height: 1),
                      ListView.separated(
                        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                        itemCount: listaPaginadaExibida.length,
                        separatorBuilder: (context, index) => const Divider(color: Colors.white10, height: 1),
                        itemBuilder: (context, index) {
                          final emp = listaPaginadaExibida[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            child: Row(
                              children: [
                                Expanded(flex: 3, child: Row(children: [Container(width: 28, height: 28, decoration: BoxDecoration(color: emp['cor'], borderRadius: BorderRadius.circular(4)), alignment: Alignment.center, child: Text(emp['sigla'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(emp['nome'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis), Text('DOC: ${emp['cnpj']}', style: const TextStyle(color: Colors.white38, fontSize: 9))]))])),
                                Expanded(flex: 2, child: Text(emp['plano'], style: const TextStyle(color: Colors.white70, fontSize: 11))),
                                Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(emp['central'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), Row(children: [Container(width: 5, height: 5, decoration: BoxDecoration(color: emp['c_status'] == 'Online' ? const Color(0xFF00BFA5) : Colors.redAccent, shape: BoxShape.circle)), const SizedBox(width: 4), Text(emp['c_status'], style: TextStyle(color: emp['c_status'] == 'Online' ? const Color(0xFF00BFA5) : Colors.white38, fontSize: 9, fontWeight: FontWeight.bold))])])),
                                Expanded(flex: 1, child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [Text('${emp['term_tot']}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), Text('${emp['term_atv']} atv', style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 9, fontWeight: FontWeight.bold))])),
                                Expanded(flex: 2, child: Center(child: _buildBadgeStatusTabela(emp['status']))),
                                Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(emp['venc'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), Text(emp['venc_sub'], style: TextStyle(color: emp['venc_sub'].contains('Atrasado') || emp['venc_sub'].contains('hoje') ? Colors.redAccent : Colors.orangeAccent, fontSize: 9, fontWeight: FontWeight.bold))])),
                                SizedBox(
                                  width: 30, 
                                  child: PopupMenuButton<String>(
                                    icon: const Icon(Icons.more_vert, color: Colors.white38, size: 16), 
                                    padding: EdgeInsets.zero, 
                                    color: const Color(0xFF141416), 
                                    itemBuilder: (context) => [
                                      const PopupMenuItem(value: 'Ativa', child: Text('🟢 Ativar Sinal', style: TextStyle(color: Colors.white, fontSize: 10))), 
                                      const PopupMenuItem(value: 'Suspensa', child: Text('🟠 Suspender', style: TextStyle(color: Colors.white, fontSize: 10))), 
                                      const PopupMenuItem(value: 'Inadimplente', child: Text('🔴 Inadimplência', style: TextStyle(color: Colors.white, fontSize: 10))),
                                    ], 
                                    onSelected: (val) => setState(() { 
                                      emp['status'] = val; 
                                      if(val == 'Suspensa') emp['cor'] = Colors.orange; 
                                      if(val == 'Inadimplente') emp['cor'] = Colors.red; 
                                      if(val == 'Ativa') emp['cor'] = const Color(0xFF0D47A1); 
                                    }),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text('Exibir: ', style: TextStyle(color: Colors.white38, fontSize: 10)),
                          DropdownButton<int>(
                            value: _itensPorPagina,
                            dropdownColor: const Color(0xFF141416),
                            style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold),
                            icon: const Icon(Icons.arrow_drop_down, color: Colors.white38, size: 14),
                            underline: const SizedBox(),
                            items: [5, 10, 30].map((int quant) => DropdownMenuItem<int>(value: quant, child: Text('$quant linhas'))).toList(),
                            onChanged: (int? novoValor) => setState(() { _itensPorPagina = novoValor!; _paginaAtual = 1; }),
                          ),
                        ],
                      ),
                      Text(totalFiltrados == 0 ? 'Nenhum registro encontrado' : 'Mostrando ${indiceInicial + 1} a $indiceFinal de $totalFiltrados empresas (Pág $_paginaAtual/$totalPaginas)', style: const TextStyle(color: Colors.white38, fontSize: 10)),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.chevron_left, color: _paginaAtual > 1 ? const Color(0xFF00BFA5) : Colors.white10, size: 16),
                            onPressed: _paginaAtual > 1 ? () => setState(() => _paginaAtual--) : null,
                          ),
                          IconButton(
                            icon: Icon(Icons.chevron_right, color: _paginaAtual < totalPaginas ? const Color(0xFF00BFA5) : Colors.white10, size: 16),
                            onPressed: _paginaAtual < totalPaginas ? () => setState(() => _paginaAtual++) : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 160, padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Resumo Geral', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Wrap(children: [Text('$totEmp ', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)), const Text('Cadastradas', style: TextStyle(color: Colors.white38, fontSize: 9))]), const SizedBox(height: 2), const Text('Ver todas', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 9, fontWeight: FontWeight.bold)), const Divider(color: Colors.white10, height: 12), _buildItemLinhaResumo('Ativas', totAtv, const Color(0xFF00BFA5)), _buildItemLinhaResumo('Susp.', totSusp, Colors.orangeAccent), _buildItemLinhaResumo('Inad.', totInad, Colors.redAccent), _buildItemLinhaResumo('Bloq.', '0', Colors.grey), const Divider(color: Colors.white10, height: 16), const Text('Receita mensal', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)), const Text('R\$ 12.850', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)), const Text('+15,7%', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 9, fontWeight: FontWeight.bold)), const Divider(color: Colors.white10, height: 16), const Text('Ações rápidas', style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)), const SizedBox(height: 4), InkWell(onTap: _abrirCardNovaEmpresa, child: _buildLinkAcaoRapida('+ Nova empresa')), _buildLinkAcaoRapida('⚙ Planos'), _buildLinkAcaoRapida('📅 Vencimentos'), _buildLinkAcaoRapida('📊 Relatórios')]),
        ),
      ],
    );
  }

  Widget _buildMiniCard(String t, String v, String sub, Color c, IconData i) { return Expanded(child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Flexible(child: Text(t, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)), Icon(i, size: 14, color: Colors.white24)]), const SizedBox(height: 2), Text(v, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900)), Text(sub, style: TextStyle(color: sub.contains('ativas') || sub.contains('total') ? const Color(0xFF00BFA5) : c, fontSize: 9, fontWeight: FontWeight.bold))]))); }
  Widget _buildBadgeStatusTabela(String s) { final Color col = s == 'Ativa' ? const Color(0xFF00BFA5) : (s == 'Suspensa' ? Colors.orangeAccent : Colors.redAccent); return Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: col.withOpacity(0.12), borderRadius: BorderRadius.circular(4)), child: Text(s, style: TextStyle(color: col, fontSize: 9, fontWeight: FontWeight.bold))); }
  Widget _buildItemLinhaResumo(String label, String val, Color c) { return Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(children: [Container(width: 5, height: 5, decoration: BoxDecoration(color: c, shape: BoxShape.circle)), const SizedBox(width: 5), Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)), const Spacer(), Text(val, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))])); }
  Widget _buildLinkAcaoRapida(String t) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text(t, style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold)));
  Widget _buildCampoBuscaTabela() => Container(height: 32, decoration: BoxDecoration(color: const Color(0xFF1C1C1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: Row(children: [const SizedBox(width: 8), const Icon(Icons.search, color: Colors.white24, size: 14), const SizedBox(width: 6), Expanded(child: TextField(controller: _buscaController, style: const TextStyle(color: Colors.white, fontSize: 11), decoration: const InputDecoration(hintText: 'Buscar empresa...', hintStyle: TextStyle(color: Colors.white24, fontSize: 10), border: InputBorder.none, contentPadding: EdgeInsets.only(bottom: 12))))]));
  Widget _buildCampoTexto(String label, TextEditingController ctrl, String hint) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(children: [Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)), const SizedBox(width: 6), Expanded(child: Container(height: 24, padding: const EdgeInsets.symmetric(horizontal: 6), decoration: BoxDecoration(color: const Color(0xFF1A1A1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: TextField(controller: ctrl, style: const TextStyle(color: Colors.white, fontSize: 10), onChanged: (val) { if (label.contains('CNPJ') || label.contains('CPF')) { final formatado = _aplicarMascaraCnpj(val); ctrl.value = TextEditingValue(text: formatado, selection: TextSelection.collapsed(offset: formatado.length)); } }, decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Colors.white12, fontSize: 9), border: InputBorder.none, contentPadding: const EdgeInsets.only(bottom: 16)))))]));
  Widget _buildDropdownGenerico(String presidential, List<String> itens, ValueChanged<String?> mudar) => Container(height: 24, width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 6), decoration: BoxDecoration(color: const Color(0xFF1A1A1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: presidential, dropdownColor: const Color(0xFF141416), style: const TextStyle(color: Colors.white, fontSize: 10), icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white38, size: 12), items: itens.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: mudar)));
  Widget _buildLinhaFichaCard(String label, String val, Color col) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9)), Text(val, style: TextStyle(color: col, fontSize: 9, fontWeight: FontWeight.bold))]));
}
