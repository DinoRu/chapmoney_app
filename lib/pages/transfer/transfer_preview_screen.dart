import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/finance_models.dart';
import '../../data/models/transfer_preview_data.dart';
import '../../service_locator.dart';
import '../blocs/transfer_preview/transfer_preview_bloc.dart';
import 'transfer_success_screen.dart';

class TransferPreviewPage extends StatelessWidget {
  final TransferPreviewData data;

  const TransferPreviewPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransferPreviewBloc>()
        ..add(
          TransferPreviewEvent.loadPreview(
            fromCountryId: data.fromCountryId,
            toCountryId: data.toCountryId,
            amount: data.amount,
            includeFee: data.includeFee,
            paymentTypeId: data.paymentTypeId,
            receivingTypeId: data.receivingTypeId,
            recipientName: data.recipientName,
            recipientPhone: data.recipientPhone,
          ),
        ),
      child: _TransferPreviewView(data: data),
    );
  }
}

class _TransferPreviewView extends StatelessWidget {
  final TransferPreviewData data;

  const _TransferPreviewView({required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Récapitulatif'),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocConsumer<TransferPreviewBloc, TransferPreviewState>(
        listener: (context, state) {
          state.maybeWhen(
            // ✅ CHANGEMENT: On écoute "confirmed" au lieu de "success"
            // Pas de transaction ici — juste le preview
            confirmed: (preview) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => TransferSuccessPage(
                    preview: preview,
                    // ❌ Plus de transaction ici !
                  ),
                ),
              );
            },
            error: (message, _) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: Colors.red,
                  action: SnackBarAction(
                    label: 'Réessayer',
                    textColor: Colors.white,
                    onPressed: () {
                      context.read<TransferPreviewBloc>().add(
                        const TransferPreviewEvent.retry(),
                      );
                    },
                  ),
                ),
              );
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => _buildLoading(),
            loaded: (preview) => _buildContent(context, preview),
            error: (message, _) => _buildError(context, message),
            orElse: () => const Center(child: Text('Initialisation...')),
          );
        },
      ),
    );
  }

  // ============================================
  // Le reste de l'UI reste IDENTIQUE
  // (loading, error, content, cards, etc.)
  // ============================================

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          SizedBox(height: 16.h),
          Text(
            'Calcul en cours...',
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48.w, color: Colors.red),
            SizedBox(height: 16.h),
            Text(
              message,
              style: TextStyle(fontSize: 14.sp, color: Colors.red),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: () {
                context.read<TransferPreviewBloc>().add(
                  const TransferPreviewEvent.retry(),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, TransferPreviewResponse preview) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildMainCard(preview),
          SizedBox(height: 12.h),
          _buildInfoCard(preview),
          SizedBox(height: 24.h),
          _buildConfirmButton(context),
        ],
      ),
    );
  }

  Widget _buildMainCard(TransferPreviewResponse preview) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vous envoyez',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        CountryFlag.fromCountryCode(
                          data.fromCountryIso,
                          theme: ImageTheme(
                            shape: const Circle(),
                            width: 20,
                            height: 20,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          data.fromCountryName,
                          style: TextStyle(fontSize: 13.sp),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  preview.formattedSenderAmount,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            const Divider(),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ils reçoivent',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        CountryFlag.fromCountryCode(
                          data.toCountryIso,
                          theme: ImageTheme(
                            shape: const Circle(),
                            width: 20,
                            height: 20,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          data.toCountryName,
                          style: TextStyle(fontSize: 13.sp),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  preview.formattedReceiverAmount,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            const Divider(thickness: 2),
            SizedBox(height: 16.h),
            _buildDetailRow('Frais', preview.formattedFee, Colors.orange[700]),
            SizedBox(height: 8.h),
            _buildDetailRow(
              'Total à payer',
              preview.formattedTotalToPay,
              Colors.blue[700],
              isBold: true,
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.trending_up, size: 14.w, color: Colors.blue[700]),
                  SizedBox(width: 6.w),
                  Text(
                    preview.formattedExchangeRate,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    Color? color, {
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 14.sp : 13.sp,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16.sp : 14.sp,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(TransferPreviewResponse preview) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Informations',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),
            const Divider(),
            SizedBox(height: 12.h),
            _buildCompactInfoRow(
              Icons.send,
              'Paiement',
              data.paymentTypeName,
              Colors.orange,
            ),
            SizedBox(height: 12.h),
            _buildCompactInfoRow(
              Icons.person,
              'Destinataire',
              preview.recipientName,
              Colors.blue,
            ),
            SizedBox(height: 8.h),
            _buildCompactInfoRow(
              Icons.phone,
              'Téléphone',
              preview.recipientPhone,
              Colors.blue,
            ),
            SizedBox(height: 8.h),
            _buildCompactInfoRow(
              Icons.account_balance_wallet,
              'Réception',
              data.receivingTypeName,
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactInfoRow(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(6.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, size: 16.w, color: color),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: ElevatedButton(
        onPressed: () {
          // ✅ Ceci ne crée plus de transaction !
          // Ça émet juste "confirmed" → listener navigue vers success
          context.read<TransferPreviewBloc>().add(
            const TransferPreviewEvent.confirmTransfer(),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 22.w),
            SizedBox(width: 10.w),
            Text(
              'Confirmer le transfert',
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
