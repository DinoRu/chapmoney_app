import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  String _appVersion = '...';
  String _buildNumber = '...';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion = packageInfo.version;
      _buildNumber = packageInfo.buildNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Logo et version
            _buildAppInfo(),

            SizedBox(height: 32.h),

            // Informations
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  _buildInfoItem(
                    icon: Icons.info_outline,
                    title: 'Version',
                    subtitle: '$_appVersion (Build $_buildNumber)',
                  ),
                  Divider(height: 1),
                  _buildInfoItem(
                    icon: Icons.update,
                    title: 'Dernière mise à jour',
                    subtitle: 'Décembre 2025',
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Documents légaux
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  _buildLegalItem(
                    icon: Icons.description_outlined,
                    title: 'Conditions d\'utilisation',
                    onTap: () => _showLegalDocument(
                      context,
                      'Conditions d\'utilisation',
                      _termsOfService,
                    ),
                  ),
                  Divider(height: 1),
                  _buildLegalItem(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Politique de confidentialité',
                    onTap: () => _showLegalDocument(
                      context,
                      'Politique de confidentialité',
                      _privacyPolicy,
                    ),
                  ),
                  Divider(height: 1),
                  _buildLegalItem(
                    icon: Icons.gavel_outlined,
                    title: 'Mentions légales',
                    onTap: () => _showLegalDocument(
                      context,
                      'Mentions légales',
                      _legalNotice,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            // Autres
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                children: [
                  //   _buildLegalItem(
                  //     icon: Icons.code,
                  //     title: 'Licences open source',
                  //     onTap: () => showLicensePage(
                  //       context: context,
                  //       applicationName: 'Chapmoney',
                  //       applicationVersion: _appVersion,
                  //     ),
                  //   ),
                  //   Divider(height: 1),
                  _buildLegalItem(
                    icon: Icons.star_outline,
                    title: 'Noter l\'application',
                    onTap: () {
                      // TODO: Launch app store
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 32.h),

            // Footer
            Text(
              '© 2025 Chapmoney',
              style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 4.h),
            Text(
              'Tous droits réservés',
              style: TextStyle(fontSize: 11.sp, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppInfo() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            'assets/images/chm_logo.png',
            width: 55.sp,
            height: 55.sp,
          ),
        ),
        SizedBox(height: 16.h),
        Text(
          'Chapmoney',
          style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8.h),
        Text(
          'Transferts d\'argent rapides et sécurisés',
          style: TextStyle(fontSize: 13.sp),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String subtitle,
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
        style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
      ),
    );
  }

  Widget _buildLegalItem({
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

  void _showLegalDocument(BuildContext context, String title, String content) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: EdgeInsets.only(top: 12.h, bottom: 8.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),

            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            Divider(height: 1),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Text(
                  content,
                  style: TextStyle(
                    fontSize: 13.sp,
                    height: 1.6,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Documents légaux (à remplacer par vos vrais documents)
  static const String _termsOfService = '''
CONDITIONS D'UTILISATION

Dernière mise à jour : Décembre 2024

1. Acceptation des conditions
En utilisant MoneyTransfer, vous acceptez les présentes conditions d'utilisation.

2. Services fournis
MoneyTransfer est une plateforme de transfert d'argent international.

3. Compte utilisateur
Vous devez créer un compte pour utiliser nos services. Vous êtes responsable de la sécurité de votre compte.

4. Frais et paiements
Les frais de transfert sont affichés avant la confirmation. Tous les paiements sont définitifs.

5. Responsabilités
Vous êtes responsable de l'exactitude des informations fournies.

6. Résiliation
Nous nous réservons le droit de suspendre ou de résilier votre compte en cas de violation.

7. Modifications
Nous pouvons modifier ces conditions à tout moment.

Pour plus d'informations, contactez support@app.com
''';

  static const String _privacyPolicy = '''
POLITIQUE DE CONFIDENTIALITÉ

Dernière mise à jour : Décembre 2024

1. Collecte d'informations
Nous collectons les informations que vous nous fournissez lors de votre inscription et utilisation.

2. Utilisation des données
Vos données sont utilisées pour traiter vos transferts et améliorer nos services.

3. Partage des données
Nous ne vendons pas vos données. Nous les partageons uniquement avec nos partenaires de paiement.

4. Sécurité
Nous utilisons un cryptage de niveau bancaire pour protéger vos données.

5. Cookies
Nous utilisons des cookies pour améliorer votre expérience.

6. Vos droits
Vous pouvez demander l'accès, la modification ou la suppression de vos données.

7. Contact
Pour toute question, contactez privacy@app.com
''';

  static const String _legalNotice = '''
MENTIONS LÉGALES

Raison sociale : MoneyTransfer SAS
Siège social : [Adresse]
Capital social : [Montant]
Numéro d'immatriculation : [Numéro]

Directeur de la publication : [Nom]

Hébergement :
[Nom de l'hébergeur]
[Adresse]

Contact :
Email : contact@app.com
Téléphone : +221 XX XXX XX XX
''';
}
