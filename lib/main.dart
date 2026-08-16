import 'package:flutter/material.dart';
import 'aba_dashboard.dart';
import 'aba_empresas.dart';
import 'aba_terminais.dart';
import 'aba_licencas.dart';
import 'aba_planos.dart';
import 'aba_pagamentos.dart';
import 'aba_financeiro.dart';
import 'aba_relatorios.dart';
import 'hub_gerenciamento.dart';
import 'aba_switch.dart';

void main() {
  runApp(const EcoGestApp());
}

class EcoGestApp extends StatelessWidget {
  const EcoGestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoGest ERP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F11),
      ),
      home: const PainelMestrePlataforma(),
    );
  }
}

class PainelMestrePlataforma extends StatefulWidget {
  const PainelMestrePlataforma({super.key});

  @override
  State<PainelMestrePlataforma> createState() => _PainelMestrePlataformaState();
}

class _PainelMestrePlataformaState extends State<PainelMestrePlataforma> {
  // 🎛️ CONTROLE DE ESTADOS DO CHASSI DE NAVEGAÇÃO TRAVADO
  String _abaAtiva = 'Dashboard';
  bool _isMenuExpandido = true;
  bool _isGerenciamentoGavetaAberta = false;

  // 📡 FILTRO DE RENDERIZAÇÃO DAS PÁGINAS DA DIREITA
  Widget _renderizarPaginaAtiva() {
    switch (_abaAtiva) {
      case 'Dashboard': return const AbaDashboard();
      case 'Empresas': return const AbaEmpresas();
      case 'Terminais': return const AbaTerminais();
      case 'Licenças': return const AbaLicencas();
      case 'Planos': return const AbaPlanos();
      case 'Pagamentos': return const AbaPagamentos();
      case 'Financeiro': return const AbaFinanceiro();
      case 'Relatórios': return const AbaRelatorios();
      case 'Gerenciamento': return const HubGerenciamento();
      case 'Geral': return const Center(child: Text('Sub-Aba Geral em Construção', style: TextStyle(color: Colors.white38, fontSize: 14)));
      case 'PlanosG': return const Center(child: Text('Sub-Aba Planos de Gerenciamento em Construção', style: TextStyle(color: Colors.white38, fontSize: 14)));
      case 'Segurança': return const Center(child: Text('Sub-Aba Security em Construção', style: TextStyle(color: Colors.white38, fontSize: 14)));
      case 'Notificações': return const Center(child: Text('Sub-Aba Notificações em Construção', style: TextStyle(color: Colors.white38, fontSize: 14)));
      case 'Integrações': return const Center(child: Text('Sub-Aba Integrações em Construção', style: TextStyle(color: Colors.white38, fontSize: 14)));
      case 'Switch': return const AbaSwitch();
      default: return const AbaDashboard();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // 🎨 LADO ESQUERDO: BARRA COMPACTA EM 165 PIXELS (SETA NA LINHA)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: _isMenuExpandido ? 165 : 60, 
            color: _isMenuExpandido ? const Color(0xFF121214) : const Color(0xFF00BFA5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  height: 120, 
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.blur_on, color: _isMenuExpandido ? const Color(0xFF00BFA5) : Colors.white, size: 30),
                      if (_isMenuExpandido) ...[
                        const SizedBox(height: 4),
                        RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(text: 'Eco', style: TextStyle(color: Color(0xFF00BFA5), fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                              TextSpan(text: 'Gest', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('CONT.', style: TextStyle(color: Colors.white38, fontSize: 6, fontWeight: FontWeight.bold)),
                            Container(margin: const EdgeInsets.symmetric(horizontal: 2), width: 2, height: 2, decoration: const BoxDecoration(color: Color(0xFF00BFA5), shape: BoxShape.circle)),
                            const Text('GESTÃO', style: TextStyle(color: Colors.white38, fontSize: 6, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                Divider(color: _isMenuExpandido ? Colors.white10 : Colors.white24, height: 1),
                
                // LISTA DOS 10 BOTÕES INTEGRAIS SLIM RESPIRO MAXIMUM
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                    children: [
                      _buildBotaoMenuNormal('Dashboard', Icons.dashboard_outlined),
                      _buildBotaoMenuNormal('Empresas', Icons.business_outlined),
                      _buildBotaoMenuNormal('Terminais', Icons.phone_android_outlined),
                      _buildBotaoMenuNormal('Licenças', Icons.key_outlined),
                      _buildBotaoMenuNormal('Planos', Icons.card_membership_outlined),
                      _buildBotaoMenuNormal('Pagamentos', Icons.payment_outlined),
                      _buildBotaoMenuNormal('Financeiro', Icons.monetization_on_outlined),
                      _buildBotaoMenuNormal('Relatórios', Icons.analytics_outlined),
                      _buildBotaoGerenciamentoCascata(),
                      _buildBotaoMenuNormal('Switch', Icons.toggle_on_outlined),
                    ],
                  ),
                ),
                
                // CONTROLE RETRÁTIL NO RODAPÉ
                Padding(
                  padding: EdgeInsets.only(left: _isMenuExpandido ? 8 : 6),
                  child: IconButton(
                    icon: Icon(_isMenuExpandido ? Icons.chevron_left : Icons.chevron_right, color: Colors.white, size: 18),
                    onPressed: () => setState(() => _isMenuExpandido = !_isMenuExpandido),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Container(width: 1, color: const Color(0xFF00BFA5)),
          
          // 🎨 LADO DIREITO: CORRIGIDO ANCORAGEM REATIVA DE BORDA A BORDA (SUMIU O BURACO VAZIO!)
          Expanded(
            child: Container(
              color: const Color(0xFF0F0F11),
              padding: const EdgeInsets.only(left: 12, top: 16, right: 12, bottom: 12), 
              child: _renderizarPaginaAtiva(),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildBotaoMenuNormal(String nome, IconData icone) {
    final bool isSelecionado = _abaAtiva == nome;
    
    // 🔒 TRAVADO EM BRANCO BRILHANTE ABSOLUTO SE NÃO SELECIONADO
    final Color corItem = _isMenuExpandido 
        ? (isSelecionado ? const Color(0xFF00BFA5) : Colors.white)
        : Colors.white;

    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      child: ListTile(
        dense: true,
        minLeadingWidth: 20,
        leading: Icon(icone, color: isSelecionado ? const Color(0xFF00BFA5) : Colors.white, size: 16),
        title: _isMenuExpandido 
            ? Text(nome, style: TextStyle(color: corItem, fontSize: 11, fontWeight: FontWeight.bold))
            : null,
        onTap: () => setState(() {
          _abaAtiva = nome;
          if (nome != 'Gerenciamento') {
            _isGerenciamentoGavetaAberta = false;
          }
        }),
      ),
    );
  }
  Widget _buildBotaoGerenciamentoCascata() {
    final bool isSelecionado = _abaAtiva == 'Gerenciamento' || _isGerenciamentoGavetaAberta;
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            dense: true,
            minLeadingWidth: 20,
            leading: Icon(Icons.settings_outlined, color: isSelecionado ? const Color(0xFF00BFA5) : Colors.white, size: 16),
            title: _isMenuExpandido 
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // 🔒 TRAVADO EM BRANCO BRILHANTE ABSOLUTO SE NÃO SELECIONADO
                      Text('Gerenciar', style: TextStyle(color: isSelecionado ? const Color(0xFF00BFA5) : Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      Icon(_isGerenciamentoGavetaAberta ? Icons.expand_less : Icons.expand_more, color: Colors.white, size: 14),
                    ],
                  )
                : null,
            onTap: () => setState(() {
              _abaAtiva = 'Gerenciamento';
              _isGerenciamentoGavetaAberta = !_isGerenciamentoGavetaAberta;
            }),
          ),
          if (_isGerenciamentoGavetaAberta && _isMenuExpandido) ...[
            _buildSubItemCascata('Geral'),
            _buildSubItemCascata('PlanosG'),
            _buildSubItemCascata('Segurança'),
            _buildSubItemCascata('Notificações'),
            _buildSubItemCascata('Integrações'),
          ],
        ],
      ),
    );
  }

  Widget _buildSubItemCascata(String nomeSub) {
    final bool isSel = _abaAtiva == nomeSub;
    return Padding(
      padding: const EdgeInsets.only(left: 32.0, bottom: 1),
      child: InkWell(
        onTap: () => setState(() => _abaAtiva = nomeSub),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Text(nomeSub, style: TextStyle(color: isSel ? const Color(0xFF00BFA5) : Colors.white38, fontSize: 10, fontWeight: isSel ? FontWeight.bold : FontWeight.normal)),
        ),
      ),
    );
  }
}
