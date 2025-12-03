import 'package:app1/view/widgets/appbar_global_widget.dart';
import 'package:app1/view/widgets/refresh_indicator_global_widget.dart';
import 'package:app1/view/widgets/snackbar_global_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/analytics_viewmodel.dart';

@RoutePage()
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AnalyticsViewModel()..loadData(),
      child: Consumer<AnalyticsViewModel>(
        builder: (context, vm, _) {
          final buka = vm.analytics?.buka ?? 0;
          final tutup = vm.analytics?.tutup ?? 0;
          final me = vm.analytics?.me ?? 0;
          final notMe = vm.analytics?.notMe ?? 0;

          return Scaffold(
            appBar: const AppbarGlobalWidget(
              title: 'Smart Door Garage - Analytics',
            ),
            backgroundColor: Colors.grey[50],
            body: RefreshIndicatorGlobalWidget(
              onRefresh: () async {
                await vm.refreshData();
                showSnackbar(
                  context: context,
                  type: SnackbarType.info,
                  message: "Statistik berhasil diperbarui!",
                );
              },
              child:
                  vm.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : vm.errorMessage != null
                      ? Center(child: Text(vm.errorMessage!))
                      : SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                "Statistik Aktivitas Pintu",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // 📊 Grafik Bar
                            _buildBarChart(buka, tutup),

                            const SizedBox(height: 30),

                            const Center(
                              child: Text(
                                "Deteksi Speaker",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildSpeakerStats(me, notMe),

                            const SizedBox(height: 30),

                            const Center(
                              child: Text(
                                "Keberhasilan Deteksi & Perintah",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildPieChart(buka, tutup, me, notMe),
                          ],
                        ),
                      ),
            ),
          );
        },
      ),
    );
  }

  // ------------------ Widgets Builder ------------------

  Widget _buildBarChart(double buka, double tutup) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: SizedBox(
        height: 220,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            barGroups: [
              BarChartGroupData(
                x: 0,
                barRods: [
                  BarChartRodData(
                    toY: buka,
                    color: const Color(0xFF112C58),
                    width: 30,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ],
              ),
              BarChartGroupData(
                x: 1,
                barRods: [
                  BarChartRodData(
                    toY: tutup,
                    color: const Color(0xFF838CA9),
                    width: 30,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ],
              ),
            ],
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, _) {
                    switch (value.toInt()) {
                      case 0:
                        return const Text("Buka");
                      case 1:
                        return const Text("Tutup");
                      default:
                        return const SizedBox();
                    }
                  },
                ),
              ),
              leftTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
            ),
            borderData: FlBorderData(show: false),
            gridData: FlGridData(show: false),
          ),
        ),
      ),
    );
  }

  Widget _buildSpeakerStats(double me, double notMe) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Speaker Me", style: TextStyle(fontSize: 16)),
              Text(
                "${me.toInt()} kali",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Speaker NotMe", style: TextStyle(fontSize: 16)),
              Text(
                "${notMe.toInt()} kali",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart(double buka, double tutup, double me, double notMe) {
    final total = me + notMe + 0.0001;
    final correct = (buka + tutup).toDouble();
    final wrong = (me - correct).clamp(0, me).toDouble();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 220,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                    color: const Color(0xFF141563),
                    value: correct,
                    title: "${(correct / total * 100).toStringAsFixed(1)}%",
                    radius: 60,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  PieChartSectionData(
                    color: const Color(0xFF6278DB),
                    value: wrong,
                    title: "${(wrong / total * 100).toStringAsFixed(1)}%",
                    radius: 60,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  PieChartSectionData(
                    color: const Color(0xFF539CA2),
                    value: notMe,
                    title: "${(notMe / total * 100).toStringAsFixed(1)}%",
                    radius: 60,
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                centerSpaceRadius: 40,
                sectionsSpace: 3,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildLegend(),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            _LegendDot(
              color: Color(0xFF141563),
              label: "'Me' + Perintah Benar",
            ),
            _LegendDot(
              color: Color(0xFF6278DB),
              label: "'Me' + Perintah Salah",
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [_LegendDot(color: Color(0xFF539CA2), label: "'NotMe'")],
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),
      ],
    );
  }
}
