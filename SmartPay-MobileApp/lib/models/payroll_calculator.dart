class PayrollResult {
  final double baseSalary;
  final double allowances;
  final double overtimePay;
  final double grossSalary;
  final double nssfDeduction;
  final double incomeTax;
  final double netSalary;

  const PayrollResult({
    required this.baseSalary,
    required this.allowances,
    required this.overtimePay,
    required this.grossSalary,
    required this.nssfDeduction,
    required this.incomeTax,
    required this.netSalary,
  });
}

class PayrollCalculator {
  static PayrollResult calculate({
    required double baseSalary,
    required double allowances,
    required int overtimeHours,
  }) {
    final double hourlyRate = baseSalary / 160.0;
    final double overtimePay = overtimeHours * hourlyRate * 1.5;
    final double grossSalary = baseSalary + allowances + overtimePay;

    final double nssfDeduction = baseSalary * 0.04;
    final double taxableIncome = grossSalary - nssfDeduction;

    double incomeTax = 0.0;
    if (taxableIncome > 3000) {
      incomeTax = (2000 * 0.10) + ((taxableIncome - 3000) * 0.15);
    } else if (taxableIncome > 1000) {
      incomeTax = (taxableIncome - 1000) * 0.10;
    }

    final double netSalary = grossSalary - (nssfDeduction + incomeTax);

    return PayrollResult(
      baseSalary: baseSalary,
      allowances: allowances,
      overtimePay: overtimePay,
      grossSalary: grossSalary,
      nssfDeduction: nssfDeduction,
      incomeTax: incomeTax,
      netSalary: netSalary,
    );
  }
}
