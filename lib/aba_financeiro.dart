import 'package:flutter/material.dart';

class AbaFinanceiro extends StatefulWidget {
  const AbaFinanceiro({super.key});

  @override
  State<AbaFinanceiro> createState() => _AbaFinanceiroState();
}

class _AbaFinanceiroState extends State<AbaFinanceiro> {
  final _nomeController = TextEditingController();
  final _cnpjController = TextEditingController();
  
  String _segmentoSelecionado = 'Turismo';
  String _planoSelecionado = 'Turismo Pro';
  String _metodoSelecionado = 'PIX';

  // 📅 ALGORITMO DE CALENDÁRIO FIXADO (Hoje: 16/08/2026 -> +30 dias: 15/09/2026)
  final String _dataAtivacao = '16/08/2026';
  final String _dataVencimento = '15/09/2026';

  final List<String> _listaSegmentos = ['Turismo', 'Restaurante'];
  final List<String> _listaPlanos = ['Turismo Básico', 'Turismo Pro', 'Turismo Premium', 'Turismo Enterprise'];
  final List<String> _listaMetodos = ['PIX', 'VISA', 'MASTER', 'BOLETO'];

  @override
  void dispose() {
    _nomeController.dispose();
    _cnpjController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF141416),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFF00BFA5).withOpacity(0.4), width: 1.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Nova Empresa', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
            const Divider(color: Colors.white10, height: 12),
            
            _buildCampoTexto('Empresa:', _nomeController, 'Nome do estabelecimento'),
            _buildCampoTexto('CNPJ:', _cnpjController, 'Caracteres informados manualmente'),
            const SizedBox(height: 6),
            
            const Text('Tipo de Segmento do Estabelecimento:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
            _buildDropdownGenerico(_segmentoSelecionado, _listaSegmentos, (val) => setState(() => _segmentoSelecionado = val!)),
            const SizedBox(height: 6),

            const Text('Plano:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
            _buildDropdownGenerico(_planoSelecionado, _listaPlanos, (val) => setState(() => _planoSelecionado = val!)),
            const SizedBox(height: 6),

            const Text('Forma de Pagamento:', style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.bold)),
            _buildDropdownGenerico(_metodoSelecionado, _listaMetodos, (val) => setState(() => _metodoSelecionado = val!)),
            const Divider(color: Colors.white10, height: 12),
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
                SizedBox(height: 22, child: OutlinedButton(style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.white10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))), onPressed: () { _nomeController.clear(); _cnpjController.clear(); }, child: const Text('Cancelar', style: TextStyle(color: Colors.white38, fontSize: 9)))),
                const SizedBox(width: 6),
                SizedBox(height: 22, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00BFA5), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), padding: const EdgeInsets.symmetric(horizontal: 10)), onPressed: () {}, child: const Text('Cadastrar', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.bold)))),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCampoTexto(String label, TextEditingController ctrl, String hint) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(children: [Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)), const SizedBox(width: 6), Expanded(child: Container(height: 24, padding: const EdgeInsets.symmetric(horizontal: 6), decoration: BoxDecoration(color: const Color(0xFF1A1A1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: TextField(controller: ctrl, style: const TextStyle(color: Colors.white, fontSize: 10), decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Colors.white12, fontSize: 9), border: InputBorder.none, contentPadding: const EdgeInsets.only(bottom: 16)))))]));
  Widget _buildDropdownGenerico(String atual, List<String> itens, ValueChanged<String?> mudar) => Container(height: 24, width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 6), decoration: BoxDecoration(color: const Color(0xFF1A1A1E), borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.white10)), child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: atual, dropdownColor: const Color(0xFF141416), style: const TextStyle(color: Colors.white, fontSize: 10), icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white38, size: 12), items: itens.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: mudar)));
  Widget _buildLinhaFichaCard(String label, String val, Color cor) => Padding(padding: const EdgeInsets.symmetric(vertical: 2.0), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9)), Text(val, style: TextStyle(color: cor, fontSize: 9, fontWeight: FontWeight.bold))]));
}
