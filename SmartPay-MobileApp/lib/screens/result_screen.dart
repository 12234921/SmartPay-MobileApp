import 'package:flutter/material.dart';
import '../models/payroll_calculator.dart';

class ResultScreen extends StatelessWidget {
  final PayrollResult result;

  const ResultScreen({super.key, required this.result});

  Widget _buildRow(String label, String amount, {Color? color, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isBold ? 18 : 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: const Color(0xFF334155),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: isBold ? 20 : 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: color ?? const Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salary Breakdown'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    _buildRow('Base Salary', '\$${result.baseSalary.toStringAsFixed(2)}'),
                    _buildRow('Allowances', '+\$${result.allowances.toStringAsFixed(2)}', color: const Color(0xFF0284C7)),
                    _buildRow(
                      'Overtime Pay',
                      '+\$${result.overtimePay.toStringAsFixed(2)}',
                      color: const Color(0xFF0284C7),
                    ),
                    const Divider(height: 24),
                    _buildRow(
                      'Gross Salary',
                      '\$${result.grossSalary.toStringAsFixed(2)}',
                      isBold: true,
                    ),
                    const SizedBox(height: 12),
                    _buildRow(
                      'NSSF Deduction (4%)',
                      '-\$${result.nssfDeduction.toStringAsFixed(2)}',
                      color: const Color(0xFFDC2626),
                    ),
                    _buildRow(
                      'Income Tax',
                      '-\$${result.incomeTax.toStringAsFixed(2)}',
                      color: const Color(0xFFDC2626),
                    ),
                    const Divider(height: 24, thickness: 1.5),
                    _buildRow(
                      'Final Net Salary',
                      '\$${result.netSalary.toStringAsFixed(2)}',
                      color: const Color(0xFF16A34A),
                      isBold: true,
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Color(0xFF0284C7)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Calculate Another',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0284C7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
