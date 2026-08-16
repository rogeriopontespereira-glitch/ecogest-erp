import 'package:flutter/material.dart';

class AbaPlanos extends StatefulWidget {
  const AbaPlanos({super.key});

  @override
  State<AbaPlanos> createState() => _AbaPlanosState();
}

class _AbaPlanosState extends State<AbaPlanos> {
  // 📡 BANCO DE DADOS MOCKADO RIGOROSAMENTE IDENTICO AO SEU PRINT REAL DE PLANOS
  final List<Map<String, dynamic>> _dadosPlanos = [
    {
      'id': 'PLAN-001', 'nome': 'Turismo Básico', 'desc': 'Ideal para pequenas agências que estão começando no mercado.', 'c_val': 'R\$ 199,00', 'm_val': 'R\$ 19,90', 'icone': Icons.star_border, 'ico_cor': Colors.blueAccent, 'isPop': false,
      'max_m': '5', 'emp_ut': '3', 'status': 'Ativa', 'criado': '02/01/2024', 'recursos': ['Dashboard completo', 'Vendas e Reservas', 'Clientes', 'Relatórios básicos', 'Financeiro completo'], 'n_rec': ['Controle de Comissões', 'API de Integração']
    },
    {
      'id': 'PLAN-002', 'nome': 'Turismo Pro', 'desc': 'Para agências em crescimento que precisam de mais recursos e controle.', 'c_val': 'R\$ 399,00', 'm_val': 'R\$ 39,90', 'icone': Icons.workspace_premium, 'ico_cor': const Color(0xFF00BFA5), 'isPop': true,
      'max_m': '20', 'emp_ut': '9', 'status': 'Ativa', 'criado': '02/01/2024', 'recursos': ['Tudo do plano Básico', 'Financeiro completo', 'Controle de Comissões', 'Relatórios advanced', 'Integração com Gateways'], 'n_rec': ['API de Integração']
    },
    {
      'id': 'PLAN-003', 'nome': 'Turismo Premium', 'desc': 'Para agências de grande porte que buscam o máximo desempenho.', 'c_val': 'R\$ 599,00', 'm_val': 'R\$ 49,90', 'icone': Icons.diamond_outlined, 'ico_cor': Colors.purpleAccent, 'isPop': false,
      'max_m': '50', 'emp_ut': '4', 'status': 'Ativa', 'criado': '02/01/2024', 'recursos': ['Tudo do plano Pro', 'API de Integração', 'App do Motorista', 'Notificações Push', 'Suporte Prioritário', 'Relatórios Personalizados'], 'n_rec': []
    },
    {
      'id': 'PLAN-004', 'nome': 'Turismo Enterprise', 'desc': 'Solução completa sob medida para grandes operações e franquias.', 'c_val': 'R\$ 999,00', 'm_val': 'R\$ 69,90', 'icone': Icons.card_membership, 'ico_cor': Colors.amberAccent, 'isPop': false,
      'max_m': 'Ilimitado', 'emp_ut': '2', 'status': 'Ativa', 'criado': '02/01/2024', 'recursos': ['Tudo do plano Premium', 'Multi-empresas', 'SSO - Login Único', 'Backup Automatizado', 'Suporte 24/7', 'Treinamento e Onboarding'], 'n_rec': []
    }
  ];

  late Map<String, dynamic> _planoSelecionado;
  bool _isPainelAberto = true;

  @override
  void initState() {
    super.initState();
    // 🔒 TRAVA MECÂNICA DEFINITIVA: Carrega o plano Turismo Pro de primeira sem dar erro de tipo List!
    _planoSelecionado = _dadosPlanos [1]; 
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🛠️ Preservado o Topo Macro Limpo
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Planos', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 2),
                Text('Crie e gerencie os planos de assinatura dos seus sistemas.', style: TextStyle(color: Colors.white38, fontSize: 10)),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(color: const Color(0xFF00BFA5), borderRadius: BorderRadius.circular(4)),
              child: const Row(children: [Icon(Icons.add, color: Colors.black, size: 14), SizedBox(width: 4), Text('Novo Plano', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold))]),
            )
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
                      // 🛠️ OS 4 CARDS DE MÉTRICAS HORIZONTAIS
                      Row(
                        children: [
                          _buildMiniCardTop('Total de Planos', '4', 'planos cadastrados', Colors.blueAccent, Icons.layers_outlined),
                          const SizedBox(width: 6),
                          _buildMiniCardTop('Planos Ativos', '4', '100% do total', const Color(0xFF00BFA5), Icons.check_circle_outline),
                          const SizedBox(width: 6),
                          _buildMiniCardTop('Empresas Utilizando', '18', 'empresas ativas', Colors.purpleAccent, Icons.business_outlined),
                          const SizedBox(width: 6),
                          _buildMiniCardTop('Receita Mensal Estimada', 'R\$ 12.850,00', '+15,7% vs mês anterior', const Color(0xFF00BFA5), Icons.monetization_on_outlined),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildSubAbaTexto('Todos', isAtiva: true),
                          _buildSubAbaTexto('Ativos'),
                          _buildSubAbaTexto('Inativos'),
                          _buildSubAbaTexto('Arquivados'),
                          const Spacer(),
                          _buildCampoBuscaInterno(),
                          const SizedBox(width: 6),
                          _buildBotaoFiltrosIcone(),
                        ],
                      ),
                      const SizedBox(height: 12),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _dadosPlanos.length,
                        // 🔒 PROPORÇÃO INDUSTRIAL EM 0.45: Trava os cards nivelados e perfeitamente simétricos com o painel da direita
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 6, mainAxisSpacing: 10, childAspectRatio: 0.45),
                        itemBuilder: (context, index) {
                          return _buildCardPlanoIndividual(_dadosPlanos[index]);
                        },
                      ),
                      const SizedBox(height: 10),
                      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: const Row(children: [Icon(Icons.info_outline, color: Color(0xFF00BFA5), size: 12), SizedBox(width: 6), Expanded(child: Text('Dica: As mudanças de preços serão aplicadas apenas para novas contratações. Contratos ativos mantêm o valor atual até o próximo vencimento.', style: TextStyle(color: Colors.white38, fontSize: 9)))]))
                    ],
                  ),
                ),
              ),
              if (_isPainelAberto) ...[
                const SizedBox(width: 10),
                // 🔒 GAVETA DE DETALHES DA DIREITA NIVELADA EM 240PX
                Container(
                  width: 240,
                  margin: const EdgeInsets.only(top: 42),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Detalhes do Plano', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                          IconButton(icon: const Icon(Icons.keyboard_double_arrow_right, color: Colors.white38, size: 14), padding: EdgeInsets.zero, constraints: const BoxConstraints(), onPressed: () => setState(() => _isPainelAberto = false)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(children: [Icon(_planoSelecionado['icone'], color: _planoSelecionado['ico_cor'], size: 16), const SizedBox(width: 6), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(_planoSelecionado['nome'].toString(), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)), Text('ID: ' + _planoSelecionado['id'].toString(), style: const TextStyle(color: Colors.white24, fontSize: 8))]), const Spacer(), Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2), decoration: BoxDecoration(color: const Color(0xFF00BFA5).withOpacity(0.12), borderRadius: BorderRadius.circular(4)), child: const Text('Ativo', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 7, fontWeight: FontWeight.bold)))]),
                      const Divider(color: Colors.white10, height: 14),
                      const Text('Informações Gerais', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      _buildRowFicha('Nome do Plano', _planoSelecionado['nome'].toString()),
                      _buildRowFicha('Descrição', _planoSelecionado['desc'].toString()),
                      _buildRowFicha('Status', 'Ativo'),
                      _buildRowFicha('Criado em', _planoSelecionado['criado'].toString() + ' 10:30'),
                      _buildRowFicha('Atualizado em', '05/08/2026 14:20'),
                      const Divider(color: Colors.white10, height: 14),
                      const Text('Preços do Plano', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      _buildRowFicha('Central (PC)', _planoSelecionado['c_val'].toString() + ' /mês'),
                      _buildRowFicha('Terminal Mobile', _planoSelecionado['m_val'].toString() + ' /mês'),
                      const Divider(color: Colors.white10, height: 14),
                      const Text('Limites', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      _buildRowFicha('Máx. Terminais Mobile', _planoSelecionado['max_m'].toString()),
                      _buildRowFicha('Máx. Centrais (PC)', '1 por empresa'),
                      _buildRowFicha('Armazenamento', '50 GB'),
                      _buildRowFicha('Usuários por Terminal', '3'),
                      const Divider(color: Colors.white10, height: 14),
                      const Text('Ações', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      _buildBotaoFisicoAcao(Icons.edit_outlined, 'Editar Plano', const Color(0xFF00BFA5)),
                      const SizedBox(height: 4),
                      _buildBotaoFisicoAcao(Icons.pause_circle_outline, 'Suspender Plano', Colors.orangeAccent),
                      const SizedBox(height: 4),
                      _buildBotaoFisicoAcao(Icons.delete_outline, 'Desativar Plano', Colors.redAccent),
                    ],
                  ),
                )
              ]
            ],
          ),
        )
      ],
    );
  }

  // 🔒 MÓDULO RÍGIDO DE CONTROLE: Caixa fixa travada em 105px espreme as 3 linhas vazias antigas e o botão cola sem folgas!
  Widget _buildCardPlanoIndividual(Map<String, dynamic> p) {
    final bool isSel = _planoSelecionado['id'] == p['id'] && _isPainelAberto;
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: isSel ? const Color(0xFF00BFA5) : Colors.white10, width: isSel ? 1.5 : 1)),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(p['icone'], color: p['ico_cor'], size: 16),
              if (p['isPop']) Container(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1), decoration: BoxDecoration(color: const Color(0xFF00BFA5).withOpacity(0.15), borderRadius: BorderRadius.circular(4)), child: const Text('Mais Popular', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 7, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 4),
          Text(p['nome'], style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
          Text(p['desc'], style: const TextStyle(color: Colors.white38, fontSize: 10), maxLines: 2, overflow: TextOverflow.ellipsis),
          const Divider(color: Colors.white10, height: 10),
          const Text('Preços', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Central (PC)', style: TextStyle(color: Colors.white38, fontSize: 10)), Text(p['c_val'] + '/mês', style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 10, fontWeight: FontWeight.bold))]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Mobile', style: TextStyle(color: Colors.white38, fontSize: 10)), Text(p['m_val'] + '/mês', style: const TextStyle(color: Colors.blueAccent, fontSize: 10, fontWeight: FontWeight.bold))]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Limite Mobile', style: TextStyle(color: Colors.white38, fontSize: 10)), Text(p['max_m'], style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold))]),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Empresas uso', style: TextStyle(color: Colors.white38, fontSize: 10)), Text(p['emp_ut'], style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold))]),
          const Divider(color: Colors.white10, height: 10),
          // 🔒 TRAVADO EM 105PX: O tamanho é fixo e rígido! Reduziu a gordura de ar perfeitamente trazendo o botão pra cima!
          SizedBox(
            height: 105,
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ...((p['recursos'] as List).map((r) => Padding(padding: const EdgeInsets.symmetric(vertical: 0.5), child: Row(children: [const Icon(Icons.check, color: Color(0xFF00BFA5), size: 10), const SizedBox(width: 4), Expanded(child: Text(r, style: const TextStyle(color: Colors.white70, fontSize: 10), overflow: TextOverflow.ellipsis))])))),
                ...((p['n_rec'] as List).map((r) => Padding(padding: const EdgeInsets.symmetric(vertical: 0.5), child: Row(children: [const Icon(Icons.close, color: Colors.white24, size: 10), const SizedBox(width: 4), Expanded(child: Text(r, style: const TextStyle(color: Colors.white24, fontSize: 10), overflow: TextOverflow.ellipsis))])))),
              ],
            ),
          ),
          const Spacer(), // Rígido e simétrico: garante os botões inferiores cravados na mesma linha horizontal
          Row(
            children: [
              Expanded(child: SizedBox(height: 24, child: OutlinedButton(style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: EdgeInsets.zero), onPressed: () => setState(() { _planoSelecionado = p; _isPainelAberto = true; }), child: const Text('Ver detalhes', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 9, fontWeight: FontWeight.bold))))),
              const SizedBox(width: 4),
              Container(width: 24, height: 24, decoration: BoxDecoration(border: Border.all(color: Colors.white10), borderRadius: BorderRadius.circular(4)), child: const Icon(Icons.more_vert, color: Colors.white38, size: 11)),
            ],
          )
        ],
      ),
    );
  }

  // ELEMENTOS E CONSTRUTORES VETORIAIS DA TELA DE PLANOS
  Widget _buildMiniCardTop(String t, String v, String sub, Color c, IconData i) => Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.white10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Flexible(child: Text(t, style: const TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)), Icon(i, size: 12, color: Colors.white24)]), const SizedBox(height: 2), Text(v, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)), Text(sub, style: TextStyle(color: sub.contains('ativos') || sub.contains('+15') ? const Color(0xFF00BFA5) : c, fontSize: 8, fontWeight: FontWeight.bold))])));
  Widget _buildRowFicha(String label, String val) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9)), const SizedBox(width: 10), Expanded(child: Text(val, style: TextStyle(color: val == 'Ativo' ? const Color(0xFF00BFA5) : Colors.white70, fontSize: 9, fontWeight: FontWeight.bold), textAlign: TextAlign.end, maxLines: 2, overflow: TextOverflow.ellipsis))]));
  Widget _buildBotaoFisicoAcao(IconData icon, String label, Color cor) => SizedBox(width: double.infinity, height: 28, child: OutlinedButton.icon(style: OutlinedButton.styleFrom(side: BorderSide(color: cor), foregroundColor: cor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: EdgeInsets.zero), onPressed: () {}, icon: Icon(icon, size: 11), label: Text(label, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold))));
  Widget _buildSubAbaTexto(String t, {bool isAtiva = false}) => Padding(padding: const EdgeInsets.only(right: 12), child: Text(t, style: TextStyle(color: isAtiva ? const Color(0xFF00BFA5) : Colors.white38, fontSize: 11, fontWeight: isAtiva ? FontWeight.bold : FontWeight.normal)));
  Widget _buildCampoBuscaInterno() => Container(width: 120, height: 26, decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: const Row(children: [SizedBox(width: 6), Icon(Icons.search, color: Colors.white24, size: 12), SizedBox(width: 4), Text('Buscar plano...', style: TextStyle(color: Colors.white24, fontSize: 9))]));
  Widget _buildBotaoFiltrosIcone() => Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF141416), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: const Row(children: [Icon(Icons.tune_outlined, color: Colors.white70, size: 12), SizedBox(width: 4), Text('Filtros', style: TextStyle(color: Colors.white70, fontSize: 9))]));
}
