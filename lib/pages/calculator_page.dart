import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  String _result = '0';
  String? _errorMessage;

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }

  void _calculate(String operation) {
    setState(() {
      _errorMessage = null;
    });

    if (_num1Controller.text.isEmpty || _num2Controller.text.isEmpty) {
      _showError("Input tidak boleh kosong!");
      return;
    }

    final double? num1 = double.tryParse(_num1Controller.text);
    final double? num2 = double.tryParse(_num2Controller.text);

    if (num1 == null || num2 == null) {
      _showError("Input harus berupa angka valid!");
      return;
    }

    double calcResult = 0;

    switch (operation) {
      case '+':
        calcResult = num1 + num2;
        break;
      case '-':
        calcResult = num1 - num2;
        break;
      case '*':
        calcResult = num1 * num2;
        break;
      case '/':
        if (num2 == 0) {
          _showError("Error: Tidak bisa dibagi 0!");
          return;
        }
        calcResult = num1 / num2;
        break;
    }

    setState(() {

      _result = calcResult == calcResult.toInt() 
          ? calcResult.toInt().toString() 
          : calcResult.toStringAsFixed(2);
    });
  }

  void _showError(String message) {
    setState(() {
      _errorMessage = message;
      _result = 'Error';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.brightPink,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SafeArea(
        child: Stack(
          children: [

            Positioned(
              left: -50,
              top: 150,
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  'CALC',
                  style: GoogleFonts.poppins(
                    fontSize: 100,
                    fontWeight: FontWeight.w900,
                    color: Colors.white.withValues(alpha: 0.2),
                    letterSpacing: 10,
                  ),
                ),
              ),
            ),
            

            Positioned(
              top: 50,
              right: 10,
              child: _buildPixelBlocks(),
            ),
            
            Positioned(
              bottom: 150,
              left: 40,
              child: _buildPixelTrail(),
            ),
            

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.calculate_rounded, color: AppColors.pastelYellow, size: 36),
                      const SizedBox(width: 12),
                      Text(
                        'COMPUTE',
                        style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.pastelYellow,
                          letterSpacing: 2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.darkCharcoal,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.pastelYellow, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          offset: const Offset(4, 4),
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          offset: const Offset(8, 8),
                        ),
                      ]
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (_errorMessage != null)
                          Text(
                            _errorMessage!,
                            style: GoogleFonts.poppins(
                              color: AppColors.brightPink,
                              fontSize: 12,
                            ),
                          ),
                        Text(
                          _result,
                          style: GoogleFonts.poppins(
                            fontSize: 48,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  

                  _buildInput(_num1Controller, 'First Number'),
                  const SizedBox(height: 20),
                  _buildInput(_num2Controller, 'Second Number'),
                  const SizedBox(height: 40),
                  

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildOperationBtn('+', AppColors.neonMint),
                      _buildOperationBtn('-', AppColors.brightPink),
                      _buildOperationBtn('*', AppColors.neonCyan),
                      _buildOperationBtn('/', AppColors.pastelYellow),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String hint) {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(color: Colors.black26, offset: Offset(2, 2)),
        ]
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: GoogleFonts.poppins(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: Colors.white54),
          filled: true,
          fillColor: AppColors.darkCharcoal,
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Colors.white24, width: 1),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: AppColors.pastelYellow, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildOperationBtn(String symbol, Color color) {
    return GestureDetector(
      onTap: () => _calculate(symbol),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: AppColors.darkCharcoal,
          border: Border.all(color: color, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(4, 4),
            ),
          ]
        ),
        child: Center(
          child: Text(
            symbol == '*' ? '×' : symbol == '/' ? '÷' : symbol,
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPixelTrail() {
    return Column(
      children: List.generate(4, (index) => Padding(
        padding: EdgeInsets.only(
          bottom: 12.0, 
          left: (index % 2 == 0) ? 0 : 20.0,
        ),
        child: Container(
          width: 20,
          height: 20,
          color: Colors.white.withValues(alpha: 0.2),
        ),
      )),
    );
  }

  Widget _buildPixelBlocks() {
    return Row(
      children: List.generate(3, (index) => Padding(
        padding: const EdgeInsets.only(right: 12.0),
        child: Container(
          width: 15,
          height: 15,
          color: Colors.white.withValues(alpha: 0.15),
        ),
      )),
    );
  }
}
