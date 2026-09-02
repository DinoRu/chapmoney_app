import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aide & Support'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FAQ
            _buildSectionHeader('Questions fréquentes'),
            SizedBox(height: 12.h),

            _buildFAQSection(),

            SizedBox(height: 32.h),

            // Autres ressources
            _buildSectionHeader('Autres ressources'),
            SizedBox(height: 12.h),

            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  _buildResourceItem(
                    icon: Icons.description_outlined,
                    title: 'Guide d\'utilisation',
                    onTap: () {},
                  ),
                  Divider(height: 1),
                  _buildResourceItem(
                    icon: Icons.video_library_outlined,
                    title: 'Tutoriels vidéo',
                    onTap: () {},
                  ),
                  Divider(height: 1),
                  _buildResourceItem(
                    icon: Icons.article_outlined,
                    title: 'Centre d\'aide',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: Colors.grey[700],
      ),
    );
  }

  Widget _buildFAQSection() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Column(
        children: [
          _buildFAQItem(
            question: 'Comment effectuer un transfert ?',
            answer:
                'Pour effectuer un transfert, allez dans l\'onglet Transfert, sélectionnez le pays de destination, entrez le montant et les informations du destinataire.',
          ),
          Divider(height: 1),
          _buildFAQItem(
            question: 'Quels sont les frais de transfert ?',
            answer:
                'Les frais varient selon le montant et le pays de destination. Ils sont affichés avant la confirmation de votre transfert.',
          ),
          Divider(height: 1),
          _buildFAQItem(
            question: 'Combien de temps prend un transfert ?',
            answer:
                'La plupart des transferts sont traités en quelques minutes. Certains peuvent prendre jusqu\'à 24h selon la méthode de paiement.',
          ),
          Divider(height: 1),
          _buildFAQItem(
            question: 'Comment annuler un transfert ?',
            answer:
                'Vous pouvez annuler un transfert dans les 15 minutes suivant sa création depuis la page de détails du transfert.',
          ),
          Divider(height: 1),
          _buildFAQItem(
            question: 'Mon compte est-il sécurisé ?',
            answer:
                'Oui, nous utilisons un cryptage de niveau bancaire et une authentification à deux facteurs pour protéger votre compte.',
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItem({required String question, required String answer}) {
    return ExpansionTile(
      title: Text(
        question,
        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600),
      ),
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
          child: Text(
            answer,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey[600],
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResourceItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: Colors.blue.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: Colors.blue, size: 20.w),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      ),
      trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
      onTap: onTap,
    );
  }
}
