import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/payroll_provider.dart';
import '../../utils/app_theme.dart';

class PayrollDetailScreen extends StatefulWidget {
  final int payrollId;

  const PayrollDetailScreen({
    super.key,
    required this.payrollId,
  });

  @override
  State<PayrollDetailScreen> createState() => _PayrollDetailScreenState();
}

class _PayrollDetailScreenState extends State<PayrollDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadPayrollDetail();
    });
  }

  Future<void> _loadPayrollDetail() async {
    final payrollProvider = Provider.of<PayrollProvider>(context, listen: false);
    await payrollProvider.fetchPayrollById(widget.payrollId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de Planilla'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<PayrollProvider>(
        builder: (context, payrollProvider, child) {
          if (payrollProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (payrollProvider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppTheme.errorColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    payrollProvider.errorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadPayrollDetail,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final payroll = payrollProvider.currentPayroll;
          if (payroll == null) {
            return const Center(
              child: Text('No se pudo cargar la informacion'),
            );
          }

          final displayDate = payroll.paymentDate ?? payroll.createdAt;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppTheme.paddingLarge),
                  decoration: BoxDecoration(
                    color: payroll.pay ? AppTheme.successColor : AppTheme.warningColor,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        payroll.pay ? Icons.check_circle : Icons.pending,
                        size: 64,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        payroll.pay ? 'Planilla pagada' : 'Pago pendiente',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _SectionTitle(title: 'Informacion General'),
                _InfoCard(
                  children: [
                    _InfoRow(label: 'Planilla ID', value: '#${payroll.id}'),
                    if (payroll.periodLabel != null)
                      _InfoRow(label: 'Periodo', value: payroll.periodLabel!),
                    _InfoRow(
                      label: 'Fecha de pago',
                      value: displayDate != null
                          ? DateFormat('dd/MM/yyyy').format(displayDate)
                          : 'N/A',
                    ),
                    _InfoRow(
                      label: 'Dias trabajados',
                      value: payroll.workingDays.toStringAsFixed(0),
                    ),
                    if (payroll.jobTitle != null)
                      _InfoRow(label: 'Puesto', value: payroll.jobTitle!),
                  ],
                ),
                const SizedBox(height: 24),
                _SectionTitle(title: 'Ingresos'),
                _InfoCard(
                  children: [
                    _InfoRow(
                      label: 'Salario base',
                      value: 'Q ${NumberFormat('#,##0.00').format(payroll.baseSalary)}',
                    ),
                    if (payroll.legalBonus > 0)
                      _InfoRow(
                        label: 'Bonificacion legal',
                        value:
                            'Q ${NumberFormat('#,##0.00').format(payroll.legalBonus)}',
                      ),
                    if (payroll.agreementBonus > 0)
                      _InfoRow(
                        label: 'Bonificacion contrato',
                        value:
                            'Q ${NumberFormat('#,##0.00').format(payroll.agreementBonus)}',
                      ),
                    if (payroll.otherRevenues > 0)
                      _InfoRow(
                        label: 'Otros ingresos',
                        value:
                            'Q ${NumberFormat('#,##0.00').format(payroll.otherRevenues)}',
                      ),
                    if (payroll.overtimeAmount > 0)
                      _InfoRow(
                        label: 'Horas extras',
                        value:
                            'Q ${NumberFormat('#,##0.00').format(payroll.overtimeAmount)}',
                      ),
                    ...payroll.revenues.map(
                      (item) => _InfoRow(
                        label: item.name,
                        value: 'Q ${NumberFormat('#,##0.00').format(item.amount)}',
                      ),
                    ),
                    const Divider(),
                    _InfoRow(
                      label: 'Total ingresos',
                      value: 'Q ${NumberFormat('#,##0.00').format(payroll.totalIncome)}',
                      isHighlighted: true,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _SectionTitle(title: 'Deducciones'),
                _InfoCard(
                  children: [
                    if (payroll.igss > 0)
                      _InfoRow(
                        label: 'IGSS',
                        value: 'Q ${NumberFormat('#,##0.00').format(payroll.igss)}',
                        valueColor: AppTheme.errorColor,
                      ),
                    if (payroll.isr > 0)
                      _InfoRow(
                        label: 'ISR',
                        value: 'Q ${NumberFormat('#,##0.00').format(payroll.isr)}',
                        valueColor: AppTheme.errorColor,
                      ),
                    ...payroll.deductions.map(
                      (item) => _InfoRow(
                        label: item.name,
                        value: 'Q ${NumberFormat('#,##0.00').format(item.amount)}',
                        valueColor: AppTheme.errorColor,
                      ),
                    ),
                    _InfoRow(
                      label: 'Total deducciones',
                      value:
                          'Q ${NumberFormat('#,##0.00').format(payroll.totalDeduction)}',
                      valueColor: AppTheme.errorColor,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _SectionTitle(title: 'Salario Neto'),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppTheme.paddingLarge),
                  decoration: AppTheme.gradientDecoration.copyWith(
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Total a recibir',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Q ${NumberFormat('#,##0.00').format(payroll.netSalary)}',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<Widget> children;

  const _InfoCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTheme.paddingMedium),
      decoration: AppTheme.cardDecoration,
      child: Column(
        children: children,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlighted;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.isHighlighted = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isHighlighted ? 16 : 14,
              fontWeight: isHighlighted ? FontWeight.bold : FontWeight.normal,
              color: isHighlighted ? AppTheme.textPrimary : AppTheme.textSecondary,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: isHighlighted ? 18 : 14,
                fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w600,
                color:
                    valueColor ?? (isHighlighted ? AppTheme.primaryColor : AppTheme.textPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
