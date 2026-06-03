import 'package:flutter/material.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // título Lanterna Inteligente
      title: 'Lanterna Inteligente',
      theme: ThemeData(
        //habilitar material 3
        useMaterial3: true,
        //brilho escuro
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          //cor semente FFD700 (amarelo meio dourado)
          seedColor: AppCores.amarelo,
          //brilho escuro
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Color(0xFF0D0D0D),
        appBarTheme: AppBarTheme(
          //cor de fundo 1A1A1A
          backgroundColor: AppCores.cinzaEscuro,
          //cor da frente: branco
          foregroundColor: Colors.white,
          // centraliza o título
          centerTitle: true,
          //elevação 0
          elevation: 0,
        ),
      ),
      home: const PermissionWrapper(),
    );
  }
}
class AppCores{
  // static const amarelo = FFD700
  static const amarelo = Color(0xFFFFD700);
  // cinzaEscuro 1A1A1A
  static const cinzaEscuro = Color(0xFF1A1A1A);
  // cinzaMedio 2C2C2C
  static const cinzaMedio = Color(0xFF2C2C2C);
  // cinzaTexto 888888
  static const cinzaTexto = Color(0xFF888888);
  // vermelho EF5350
  static const vermelho = Color(0xFFEF5350);
  // azul 42A5F5
  static const azul = Color(0xFF42A5F5);
  // verde 66BB6A
  static const verde = Color(0xFF66BB6A);
  // roxo AB47BC
  static const roxo = Color(0xFFAB47BC);
}

class PermissionWrapper extends StatefulWidget{
  const PermissionWrapper({super.key});
  @override
  State<PermissionWrapper> createState() => _PermissionWrapper();
}

class _PermissionWrapperextends State<PermissionWrapper> with WidgetsBindingObserver{
  PermissionStatus _status = PermissionStatus.denied;
  bool _verificando = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _verificar();
  }
  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance.addObserver(this);
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state){
    if(state == AppLifecycleState.resumed) _verificar();
  }

  Future<void> _verificar() async {
    setState(() => _verificando = true);
    final s = await Permission.camera.status;
    setState(() {_status = s; _verificando = false; });
  }
  Future<void> _solicitar() async {
    setState(() => _verificando = true);
    final s = await Permission.camera.status;
    setState(() {_status = s; _verificando = false; });
  }
}

class LanternaScreen extends StatefulWidget{
  const LanternaScreen({super.key});
  @override
  State<LanternaScreen> createState() => _LanternaScreenState();
}

class _LanternaScreenState extends State<LanternaScreen>{
  
  void initState(){
    super.initState();
  }

  Widget build(BuildContext context){
    return Scaffold(
      //cor de fundo 0D0D0D
      backgroundColor: Color(0xFF0D0D0D),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              // padding: simétrico horizontal 20, vertical 16
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                // alinhamento mínimo do eixo: spaceBetween
                children: [
                  // Text '🔦 Lanterna'
                  Text(
                    '🔦 Lanterna',
                    //   tamanho da fonte 20, negrito, branco, letterSpacing 1.5
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  // Container (badge de status)
                  Container(
                    decoration: BoxDecoration(
                      //   cor: amarelo ou cinza por estado
                      color: estadoLigada ? AppCores.amarelo : AppCores.cinzaMedio,
                      //   raio: 20
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      //   Texto : 'LIGADA' ou 'DESLIGADA'
                      estadoLigada ? 'LIGADA' : 'DESLIGADA',
                    ),
                  ),
                ],
              ),
            ),

            // AQUI VAMOS INSERIR UM CONTAINER JUNTOS

            Container(
              // decoração: roxo se ativo, cinzaEscuro se inativo
              decoration: BoxDecoration(
                color: estadoLigada ? AppCores.roxo : AppCores.cinzaEscuro,
              ),
              child: Row(
                children: [
                  // Icon: auto_mode
                  Icon(Icons.auto_mode),
                  // Expanded: título e descrição
                  Expanded(
                    child: Text(data),
                  ),
                  Switch(value: _modoAutomatico, onChanged: _alternarModoAutomatico),
                ],
              ),
            ),

            Expanded(
              child: Center(
                child: AnimatedContainer(
                  // duration: 400ms
                  duration: Duration(milliseconds: 400),
                  // width/height: 160 se ligada, 120 se não
                  width: estadoLigada ? 160 : 120,
                  height: estadoLigada ? 160 : 120,
                  decoration: BoxDecoration(
                    // forma: círculo
                    shape: BoxShape.circle,
                    // cor: amarelo com opacidade se ligada
                    color: estadoLigada ? AppCores.amarelo.withOpacity(0.5) : AppCores.amarelo,
                    // boxShadow: brilho amarelo se ligada
                    boxShadow: estadoLigada ? 
                      [
                        BoxShadow(
                          color: AppCores.amarelo,
                          blurRadius: 20,
                          spreadRadius: 5,
                        )
                      ] 
                      : [],
                  ),
                  // Icon: flashlight_on
                  child: const Icon(Icons.flashlight_on)
                ),
              ),
            ),

            Padding(
              // padding: bottom 60
              padding: EdgeInsetsGeometry.only(bottom: 60),
              child: GestureDetector(
                // AQUI VAMOS INSERIR A AçÃO DEPOIS
                child: AnimatedContainer(
                  // duration: 300ms
                  duration: Duration(milliseconds: 300),
                  // width/height: 90, forma: círculo
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // cor: amarelo se ligada, cinzaMedio se não
                    color: estadoLigada ? AppCores.amarelo : AppCores.cinzaMedio,
                    // Icon: power_settings_new, tamanho 40
                  ),
                  child: Icon(
                      Icons.power_settings_new,
                      size: 40,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}